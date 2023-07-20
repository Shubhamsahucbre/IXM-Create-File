/**
 * Add custom parameter type to Cucumber, to import JSON from files
 */
import { defineParameterType } from '@cucumber/cucumber';
import fs from 'node:fs';
import path from 'node:path';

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
      files = [...files, ...getFileList(`${dirName}/${item.name}`)];
    } else {
      files.push([dirName, item.name]);
    }
  }

  return files;
};

/**
 * Create a new Cucumber parameter type called "fixture"
 */
defineParameterType({
  name: 'fixture',
  regexp: /[a-zA-Z0-9]+\.json/,
  transformer: (fileName) => {
    const filePath = path.resolve(__dirname, `../../tests/fixtures/`);
    const files = getFileList(filePath);
    const file = files.find((f) => f[1] === fileName);
    if (!file) {
      throw new Error(
        `Could not find fixture ${fileName} under folder /tests/fixtures`,
      );
    }
    const json = fs.readFileSync(file.join('/'), 'utf8');
    // eslint-disable-next-line @typescript-eslint/no-unsafe-return
    return JSON.parse(json);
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
