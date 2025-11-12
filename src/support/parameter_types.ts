/**
 * Add custom parameter type to Cucumber, to import JSON from files
 */
import { defineParameterType } from '@cucumber/cucumber';
import fs from 'node:fs';
import path from 'node:path';
import { lookup } from 'mime-types';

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
  const filePath = path.resolve(
    path.join(__dirname, '..', '..', 'tests', 'fixtures'),
  );
  const files = getFileList(filePath);
  const file = files.find((f) => f[1] === fileName);
  if (!file) {
    throw new Error(
      `Could not find file/fixture ${fileName} under folder /tests/fixtures`,
    );
  }
  return path.join(...file);
};

/**
 * Create a new Cucumber parameter type called "fixture"
 */
defineParameterType({
  name: 'fixture',
  regexp: /[a-zA-Z0-9\/\_\-]+\.json/,
  transformer: (fileName) => {
    const filePath = path.resolve(
      path.join(__dirname, '..', '..', 'tests', 'fixtures', fileName)
    );
    if (!fs.existsSync(filePath)) {
      throw new Error(
        `Could not find fixture file ${fileName} at ${filePath}`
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
