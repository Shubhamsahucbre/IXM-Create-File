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
  // Remove path traversal sequences (..)
  let sanitized = fileName.replace(/\.\./g, '');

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
  const normalizedPath = path.normalize(resolvedPath);
  const normalizedBase = path.normalize(baseDir);
  return normalizedPath.startsWith(normalizedBase);
};

/**
 * Recursively parses directory for files
 * @param dirName directory name where to recursively
 * @returns list of files in directory and sub-directories
 */
const getFileList = (dirName: string) => {
  let files: [folder: string, file: string][] = [];
  const items = fs.readdirSync(dirName, {
    withFileTypes: true,
  });

  for (const item of items) {
    if (item.isDirectory()) {
      files = [...files, ...getFileList(path.join(dirName, item.name))];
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

  // Build the full file path
  const resolvedPath = path.resolve(path.join(baseDir, sanitizedFileName));

  // Validate that the resolved path is within the fixtures directory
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
  transformer: (fileName) => {
    // Sanitize the file name to prevent path traversal
    const sanitizedFileName = sanitizeFileName(fileName);

    const baseDir = path.resolve(
      path.join(__dirname, '..', '..', 'tests', 'fixtures'),
    );

    const filePath = path.resolve(path.join(baseDir, sanitizedFileName));

    // Validate that the resolved path is within the fixtures directory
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
  transformer: (fileName) => {
    const filePath = findFile(fileName);
    const blob = new Blob([fs.readFileSync(filePath)], {
      // eslint-disable-next-line @typescript-eslint/no-unsafe-call
      type: `${lookup(filePath)}`,
    });
    return new File([blob], fileName);
  },
});

/**
 * Create a new Cucumber parameter type called "json"
 */
defineParameterType({
  name: 'json',
  regexp: /\{.*\}/,
  transformer: (json) => {
    // eslint-disable-next-line @typescript-eslint/no-unsafe-return
    return JSON.parse(json);
  },
});
