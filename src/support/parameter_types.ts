/**
 * Add custom parameter type to Cucumber, to import JSON from files
 */
import { defineParameterType } from '@cucumber/cucumber';
import fs from 'node:fs';
import path from 'node:path';
import { lookup } from 'mime-types';

/**
 * Sanitizes a file path by removing path traversal sequences and preventing absolute paths
 * @param fileName The file path to sanitize
 * @returns Sanitized file path without path traversal characters
 */
const sanitizeFileName = (fileName: string): string => {
  // Check for and reject NULL byte (poison NULL byte attack)
  if (fileName.indexOf('\0') !== -1) {
    throw new Error('Security: NULL byte detected in file path');
  }

  // Remove path traversal sequences (..\.. or ../../)
  let sanitized = fileName.replace(/^(\.\.(\/|\\|$))+/, '');
  sanitized = sanitized.replace(/\.\./g, '');

  // Prevent absolute paths (starting with / or C:\ etc)
  sanitized = sanitized.replace(/^[a-zA-Z]:[/\\]/, '');
  sanitized = sanitized.replace(/^[/\\]/, '');

  // Normalize path separators to forward slashes
  sanitized = sanitized.replace(/\\/g, '/');

  return sanitized;
};

/**
 * Validates that a resolved path is within the allowed base directory
 * @param resolvedPath The resolved absolute path to validate
 * @param baseDir The base directory that paths must be within
 * @returns True if path is safe, false otherwise
 */
const isPathSafe = (resolvedPath: string, baseDir: string): boolean => {
  // Check for NULL bytes in paths
  if (resolvedPath.indexOf('\0') !== -1 || baseDir.indexOf('\0') !== -1) {
    return false;
  }

  const normalizedPath = path.normalize(resolvedPath);
  const normalizedBase = path.normalize(baseDir);

  // Ensure the normalized path starts with the base directory
  return normalizedPath.startsWith(normalizedBase);
};

/**
 * Recursively parses directory for files
 * @param dirName directory name where to recursively
 * @param baseDir base directory to validate paths against (for security)
 * @returns list of files in directory and sub-directories
 */
const getFileList = (dirName: string, baseDir: string) => {
  let files: [folder: string, file: string][] = [];

  // Validate that dirName is within baseDir to prevent path traversal
  const normalizedDir = path.normalize(dirName);
  const normalizedBase = path.normalize(baseDir);
  if (!normalizedDir.startsWith(normalizedBase)) {
    throw new Error(
      'Security: Directory path attempts to access files outside allowed directory',
    );
  }

  const items = fs.readdirSync(dirName, {
    withFileTypes: true,
  });

  for (const item of items) {
    if (item.isDirectory()) {
      // Sanitize item name to prevent path traversal
      const sanitizedItemName = item.name
        .replace(/\.\./g, '')
        .replace(/^[/\\]/, '');
      const subDir = path.join(dirName, sanitizedItemName);

      // Validate subdirectory path is still within base directory
      const normalizedSubDir = path.normalize(subDir);
      if (normalizedSubDir.startsWith(normalizedBase)) {
        files = [...files, ...getFileList(subDir, baseDir)];
      }
    } else {
      files.push([dirName, item.name]);
    }
  }

  return files;
};

const findFile = (fileName: string) => {
  // Sanitize the file name to prevent path traversal
  const sanitizedFileName = sanitizeFileName(fileName);

  const baseDir = path.resolve(
    path.join(__dirname, '..', '..', 'tests', 'fixtures'),
  );

  // Use path.join to securely combine base directory with sanitized input
  const resolvedPath = path.join(baseDir, sanitizedFileName);

  // Validate using path.relative to prevent path traversal
  const relativePath = path.relative(baseDir, resolvedPath);
  if (relativePath.startsWith('..') || path.isAbsolute(relativePath)) {
    throw new Error(
      `Security: File path ${sanitizedFileName} attempts to access files outside fixtures directory`,
    );
  }

  // Additional validation using isPathSafe
  if (!isPathSafe(resolvedPath, baseDir)) {
    throw new Error(
      `Security: File path ${sanitizedFileName} attempts to access files outside fixtures directory`,
    );
  }

  // Check if file exists
  if (!fs.existsSync(resolvedPath)) {
    throw new Error(
      `Could not find file/fixture ${sanitizedFileName} under folder /tests/fixtures`,
    );
  }

  return resolvedPath;
};

/**
 * Create a new Cucumber parameter type called "fixture"
 */
defineParameterType({
  name: 'fixture',
  regexp: /[a-zA-Z0-9\/\_\-]+\.json/,
  transformer: (fileName: string) => {
    // Sanitize the file name to prevent path traversal
    const sanitizedFileName = sanitizeFileName(fileName);

    const baseDir = path.resolve(
      path.join(__dirname, '..', '..', 'tests', 'fixtures'),
    );

    // Use path.join to securely combine base directory with sanitized input
    const filePath = path.join(baseDir, sanitizedFileName);

    // Validate using path.relative to prevent path traversal
    const relativePath = path.relative(baseDir, filePath);
    if (relativePath.startsWith('..') || path.isAbsolute(relativePath)) {
      throw new Error(
        `Security: File path ${sanitizedFileName} attempts to access files outside fixtures directory`,
      );
    }

    // Additional validation using isPathSafe
    if (!isPathSafe(filePath, baseDir)) {
      throw new Error(
        `Security: File path ${sanitizedFileName} attempts to access files outside fixtures directory`,
      );
    }

    if (!fs.existsSync(filePath)) {
      throw new Error(
        `Could not find fixture file ${sanitizedFileName} at ${filePath}`,
      );
    }
    const json = fs.readFileSync(filePath, 'utf8');
    // eslint-disable-next-line @typescript-eslint/no-unsafe-return
    return JSON.parse(json);
  },
});

/**
 * Create a new Cucumber parameter type called "file"
 */
defineParameterType({
  name: 'file',
  regexp: /[a-zA-Z0-9]+\.(json|txt|xlsx|png|jpg)/,
  transformer: (fileName: string) => {
    // findFile already sanitizes and validates the path
    const filePath = findFile(fileName);
    const blob = new Blob([fs.readFileSync(filePath)], {
      // eslint-disable-next-line @typescript-eslint/no-unsafe-call
      type: `${lookup(filePath)}`,
    });
    // Use sanitized filename from the validated path
    const sanitizedName = path.basename(filePath);
    return new File([blob], sanitizedName);
  },
});

/**
 * Create a new Cucumber parameter type called "json"
 * Sanitizes input before parsing to prevent injection attacks
 */
defineParameterType({
  name: 'json',
  regexp: /\{.*\}/,
  transformer: (json: string) => {
    // Validate input is a string
    if (typeof json !== 'string') {
      throw new Error('Security: JSON parameter must be a string');
    }

    // Check for basic JSON structure - must start with { and end with }
    const trimmed = json.trim();
    if (!trimmed.startsWith('{') || !trimmed.endsWith('}')) {
      throw new Error('Security: Invalid JSON structure');
    }

    // Limit size to prevent DoS attacks (10KB max for inline JSON)
    if (trimmed.length > 10240) {
      throw new Error('Security: JSON input exceeds maximum size limit (10KB)');
    }

    try {
      // Parse JSON with reviver to sanitize
      const parsed = JSON.parse(trimmed);

      // Ensure parsed result is an object
      if (typeof parsed !== 'object' || parsed === null) {
        throw new Error('Security: JSON must parse to an object');
      }

      // eslint-disable-next-line @typescript-eslint/no-unsafe-return
      return parsed;
    } catch (error) {
      if (error instanceof SyntaxError) {
        throw new Error(`Security: Invalid JSON syntax - ${error.message}`);
      }
      throw error;
    }
  },
});
