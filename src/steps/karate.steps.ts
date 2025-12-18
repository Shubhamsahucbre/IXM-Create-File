import {
  setDefaultTimeout,
  setWorldConstructor,
  When,
  Then,
  Given,
  DataTable,
} from '@cucumber/cucumber';
import { TestDataMemory } from '../utils/customWorld';
import get from 'lodash/get';
import set from 'lodash/set';
import { query } from '../utils/apiClient';
import { waitXSeconds } from '../utils/date';
import assert from 'node:assert';
import { execSync } from 'node:child_process';
import fs, { readdirSync, statSync } from 'node:fs';
import path from 'node:path';
import { createCanvas } from 'canvas';

// Override default timetout, to have time to authenticate
setDefaultTimeout(60 * 1000);
// Override default cucumber world
setWorldConstructor(TestDataMemory);

const debug = (world: TestDataMemory, msg: string) => {
  if (process.env.DEBUG) {
    world.log(msg);
  }
};

/**
 * Fetches xpath from response data
 * @param responseData response's data
 * @param xpath path to fetch, for instance 'person[0].name'
 * @returns
 */
const extractFromResponse = <T>(responseData: unknown, xpath: string) => {
  let searchPath = xpath.substring('response'.length);
  if (searchPath.length === 0) return responseData as T;
  if (searchPath.startsWith('.')) searchPath = searchPath.substring(1);
  return get(responseData, searchPath) as T;
};

const extractFromRequest = <T>(requestBody: unknown, xpath: string) => {
  let searchPath = xpath.substring('request'.length);
  if (searchPath.length === 0) return requestBody as T;
  if (searchPath.startsWith('.')) searchPath = searchPath.substring(1);
  return get(requestBody, searchPath) as T;
};

Given('url {string}', function (this: TestDataMemory, url: string) {
  // Handles dynamic substitution with #(expression)# syntax
  // Example: Given url '/user/#(userId)#'
  const substitutionExpressions = url.match(/#\([^#]+\)#/gm);
  let newUrl = url;
  substitutionExpressions?.forEach((subs) => {
    const substitutionValue = subs.substring(2).slice(0, -2);
    newUrl = newUrl.replace(
      subs,
      evalVariable(this, substitutionValue) as string,
    );
  });
  debug(this, `url: ${newUrl}`);
<<<<<<< HEAD
  this.url = newUrl; // Stores URL in test context
=======
  this.url = newUrl;
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  console.log(`Set URL to: ${this.url}`);
});

//Step def to handle URL with path parameters
Given(
  'url {string} with path parameters {json}',
<<<<<<< HEAD
  // Handles parameterized URLs
  // Example: Given url '/user/:id/posts' with path parameters {"id": "123"}
=======
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  function (
    this: TestDataMemory,
    baseUrl: string,
    pathParams: Record<string, any>,
  ) {
    if (!baseUrl) {
      throw new Error('Base URL is required');
    }

    // Initialize or reset the URL
    let processedUrl = baseUrl;

    // Process each path parameter and replace in the URL
    Object.entries(pathParams).forEach(([key, value]) => {
      let resolvedValue = value;

      // Handle dynamic variables from the context if prefixed with "$"
      if (typeof value === 'string' && value.startsWith('$')) {
        const variableName = value.slice(1); // Remove '$' prefix
        if (this.check(variableName)) {
          resolvedValue = this.load(variableName);
        } else {
          throw new Error(
            `Dynamic value for path parameter '${key}' is undefined or not found in the context`,
          );
        }
      }

      // Validate the resolved value
      if (
        typeof resolvedValue !== 'string' &&
        typeof resolvedValue !== 'number' &&
        typeof resolvedValue !== 'boolean'
      ) {
        throw new Error(
          `Invalid parameter type for '${key}': expected string, number, or boolean, but got ${typeof resolvedValue}`,
        );
      }

      // Replace placeholder in URL with actual value
      // Support both :paramName and {paramName} formats
      const colonPlaceholder = `:${key}`;
      const bracesPlaceholder = `{${key}}`;
<<<<<<< HEAD
=======

>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
      if (processedUrl.includes(colonPlaceholder)) {
        processedUrl = processedUrl.replace(
          colonPlaceholder,
          encodeURIComponent(String(resolvedValue)),
        );
      } else if (processedUrl.includes(bracesPlaceholder)) {
        processedUrl = processedUrl.replace(
          bracesPlaceholder,
          encodeURIComponent(String(resolvedValue)),
        );
      } else {
        throw new Error(
          `Path parameter '${key}' placeholder not found in URL. Expected ':${key}' or '{${key}}' in the URL.`,
        );
      }
    });

    // Set the processed URL
    this.url = processedUrl;

    // Debug the final URL
    console.log(`Final URL with path parameters: ${this.url}`);
  },
);

Given(
  'request {json}',
  function (this: TestDataMemory, payload: Record<string, unknown>) {
    debug(this, `request json: ${JSON.stringify(payload)}`);
    this.request = payload;
  },
);

Given(
  'request {fixture}',
  function (this: TestDataMemory, payload: Record<string, unknown>) {
    const object = { ...payload };
    evalObject(this, payload, object, '');
    debug(this, `request fixture: ${JSON.stringify(object)}`);
    this.request = object;
  },
);

Given('request', function (this: TestDataMemory, payload: unknown) {
  const object = {} as Record<string, unknown>;
  if (!payload) {
    throw new Error('request should be added as datatable or docStrings');
  }
  if (payload instanceof DataTable) {
    payload.raw().forEach(([key, value]) => {
      set(object, key, evalVariable(this, value));
    });
    debug(this, `request datatable: ${JSON.stringify(object)}`);
  } else {
    const parsedPayload = JSON.parse(payload as string) as unknown;
    evalObject(this, parsedPayload, object, '');
    debug(this, `request docstrings: ${JSON.stringify(object)}`);
  }
  this.request = object;
});

Given(
  'request.{word} = random\\({string})',
  function (this: TestDataMemory, propertyName: string, prefix: string) {
    const randomValue = `${prefix}${Math.floor(Math.random() * 10 ** 9)}`;
    debug(
      this,
      `Updating request.${propertyName} to random value: ${randomValue}`,
    );
    if (!this.request) {
      this.request = {};
    }
    if (this.request instanceof FormData) {
      this.request.set(propertyName, randomValue);
    } else {
      set(this.request, propertyName, randomValue);
    }
  },
);

Given(
  /^request\.(\w+) = (?!random\()(\w+)$/,
  function (
    this: TestDataMemory,
    propertyName: string,
    evaluateString: string,
  ) {
    debug(this, `Updating request.${propertyName} to ${evaluateString}`);
    if (!this.request) {
      this.request = {};
    }
    if (this.request instanceof FormData) {
      this.request.set(
        propertyName,
        JSON.stringify(evalVariable(this, evaluateString)),
      );
    } else {
      set(this.request, propertyName, evalVariable(this, evaluateString));
    }
  },
);

Given('path {word}', function (this: TestDataMemory, path: string) {
  if (!this.url) {
    throw new Error('Missing url: you should set url before this step');
  }
  let newPath = path;
  if (path.startsWith('response')) {
    newPath = extractFromResponse<string>(this.response?.data, path);
  } else if (path.startsWith('request')) {
    newPath = extractFromRequest<string>(this.request, path);
  } else if (this.check(path)) {
    newPath = this.load(path);
  }
  const separator = this.url?.endsWith('/') ? '' : '/';
  const newUrl = this.url + separator + newPath;
  debug(this, `path: ${newUrl}`);
  this.url = newUrl;
});

Given(
  'headers {json}',
  function (this: TestDataMemory, json: Record<string, unknown>) {
    Object.keys(json).forEach((key) => {
      const value = json[key];
      const envValue =
        typeof value === 'string' &&
        value.startsWith('process.env') &&
        process.env[value.split('.').slice(-1)[0]];
      const newValue = envValue || value;
      this.headers[key] = String(newValue);
    });
    debug(this, `headers: ${JSON.stringify(this.headers)}`);
  },
);

Given(
  'form field {word} = {json}',
  function (this: TestDataMemory, fieldName: string, fieldValue: unknown) {
    if (!(this.request instanceof FormData)) {
      this.request = new FormData();
    }
    debug(this, `formField ${fieldName}: ${JSON.stringify(fieldValue)}`);
    this.request.set(fieldName, JSON.stringify(fieldValue));
  },
);

Given(
  'form field {word} = {file}',
  function (this: TestDataMemory, fieldName: string, fieldValue: File) {
    if (!(this.request instanceof FormData)) {
      this.request = new FormData();
    }
    debug(this, `formField ${fieldName}: file ${fieldValue.name}`);
    this.request.set(fieldName, fieldValue, fieldValue.name);
  },
);
Given(
  'form field {word}',
  function (this: TestDataMemory, fieldName: string, payload: unknown) {
    const object = {} as Record<string, unknown>;
    if (!(this.request instanceof FormData)) {
      this.request = new FormData();
    }
    if (!payload) {
      throw new Error('form field should be added as datatable or docStrings');
    }
    if (payload instanceof DataTable) {
      payload.raw().forEach(([key, value]) => {
        set(object, key, evalVariable(this, value));
      });
      debug(this, `request datatable: ${JSON.stringify(object)}`);
    } else {
      const parsedPayload = JSON.parse(payload as string) as unknown;
      evalObject(this, parsedPayload, object, '');
      debug(this, `request docstrings: ${JSON.stringify(object)}`);
    }
    this.request.set(fieldName, JSON.stringify(object));
  },
);

Given(
  'call feature {word}.feature',
  function (this: TestDataMemory, featureName: string) {
    try {
      const namespace = this.namespace ?? 'host';
      execSync(
        `npx cucumber-js --profile feature --tags "@reusable" "${this.serialize()}" "tests/features/${namespace}/**/${featureName}.feature"`,
        { env: process.env, stdio: 'inherit' },
      );
    } catch (e) {
      throw new Error(
        `Failed to call feature from file "${featureName}.feature": `,
      );
    }
  },
);

Given(
  'def {word} = {}',
  function (
    this: TestDataMemory,
    variableName: string,
    evaluateString: string,
  ) {
    let final: unknown;

    // Debug: Log the input values
    if (process.env.DEBUG) {
      console.log(
        `🐛 DEBUG: Setting variable "${variableName}" with value: "${evaluateString}"`,
      );
    }

    try {
      // Test if def is json
      final = JSON.parse(evaluateString) as unknown;
      if (process.env.DEBUG) {
        console.log(`🐛 DEBUG: Parsed as JSON: ${JSON.stringify(final)}`);
      }
    } catch (e) {
      final = evalVariable(this, evaluateString);
      if (process.env.DEBUG) {
        console.log(
          `🐛 DEBUG: Evaluated as variable: ${JSON.stringify(final)} (type: ${typeof final})`,
        );
      }
    }

    debug(this, `def ${variableName}: ${JSON.stringify(final)}`);

    // Enhanced debugging before assertion
    if (process.env.DEBUG) {
      console.log(
        `🐛 DEBUG: Final value for "${variableName}": ${JSON.stringify(final)} (type: ${typeof final})`,
      );
      console.log(
        `🐛 DEBUG: Is undefined: ${final === undefined}, Is null: ${final === null}`,
      );
    }

    // Check if the value is defined (not undefined or null), but allow false as a valid value
    assert.ok(
      final !== undefined && final !== null,
      `Evaluate def ${variableName} - value cannot be undefined or null`,
    );
    this.save(variableName, final);

    if (process.env.DEBUG) {
      console.log(
        `🐛 DEBUG: Successfully saved "${variableName}" = ${JSON.stringify(final)}`,
      );
    }
  },
);

// Step definition to define variables from response
Then(
  'capture def {word} = response.{word}',
  function (this: TestDataMemory, variableName: string, fieldPath: string) {
    if (!this.response) {
      throw new Error(
        'Missing response: you should call "When method ..." first',
      );
    }

    const fieldValue = get(this.response?.data || this.response, fieldPath);

    if (fieldValue === undefined) {
      throw new Error(`Field "${fieldPath}" not found in the response.`);
    }

    this.save(variableName, fieldValue);
    console.log(`Stored ${variableName} = ${fieldValue}`);

    if (this.attach) {
      this.attach(
        `Stored variable: ${variableName} = ${fieldValue}`,
        'text/plain',
      );
    }
  },
);

// Step definition to handle request with variable substitution
Given(
  'request with variables',
  function (this: TestDataMemory, docString: string) {
    if (!docString) {
      throw new Error('Request body is required');
    }

    let processedRequest = docString;

    // Replace all variables in the format $variableName
    processedRequest = processedRequest.replace(
      /\$(\w+)/g,
      (_, variableName) => {
        const value = this.load(variableName);
        if (value === undefined) {
          throw new Error(`Variable "${variableName}" not found in context`);
        }
        // Only remove quotes for string values, preserve JSON for objects/arrays
        if (typeof value === 'string') {
          return value;
        }
        return JSON.stringify(value);
      },
    );

    try {
      this.request = JSON.parse(processedRequest);
    } catch (error) {
      if (error instanceof Error) {
        throw new Error(`Invalid JSON in request body: ${error.message}`);
      }
      throw new Error('Invalid JSON in request body.');
    }

    console.log(
      'Processed request body:',
      JSON.stringify(this.request, null, 2),
    );
  },
);

// Step definition to define variables from response
Then(
  'capture def {word} = response.{word}',
  function (this: TestDataMemory, variableName: string, fieldPath: string) {
    if (!this.response) {
      throw new Error(
        'Missing response: you should call "When method ..." first',
      );
    }

    const fieldValue = get(this.response?.data || this.response, fieldPath);

    if (fieldValue === undefined) {
      throw new Error(`Field "${fieldPath}" not found in the response.`);
    }

    this.save(variableName, fieldValue);
    console.log(`Stored ${variableName} = ${fieldValue}`);

    if (this.attach) {
      this.attach(
        `Stored variable: ${variableName} = ${fieldValue}`,
        'text/plain',
      );
    }
  },
);

// Step definition to handle request with variable substitution
Given(
  'request with variables',
  function (this: TestDataMemory, docString: string) {
    if (!docString) {
      throw new Error('Request body is required');
    }

    let processedRequest = docString;

    // Replace all variables in the format $variableName
    processedRequest = processedRequest.replace(
      /\$(\w+)/g,
      (_, variableName) => {
        const value = this.load(variableName);
        if (value === undefined) {
          throw new Error(`Variable "${variableName}" not found in context`);
        }
        return JSON.stringify(value).replace(/^"(.*)"$/, '$1'); // Remove quotes if it's a string
      },
    );

    try {
      this.request = JSON.parse(processedRequest);
    } catch (error) {
      if (error instanceof Error) {
        throw new Error(`Invalid JSON in request body: ${error.message}`);
      }
      throw new Error('Invalid JSON in request body.');
    }

    console.log(
      'Processed request body:',
      JSON.stringify(this.request, null, 2),
    );
  },
);

When(
  'wait for {int} seconds',
  async function (this: TestDataMemory, seconds: number) {
    await waitXSeconds(seconds);
  },
);

// Helper function to handle DELETE method with array response
async function handleDeleteWithArrayResponse(
  world: TestDataMemory,
  url: string,
  responseData: unknown,
) {
  const separator = url.endsWith('/') ? '' : '/';

  if (Array.isArray(responseData)) {
    for (const obj of responseData) {
      if (obj && typeof obj !== 'object') {
        throw new Error('Could not find id property in array response');
      }
      await query(
        url + separator + (obj as Record<string, string>).id,
        { method: 'DELETE' },
        world,
      );
    }
  } else {
    await query(
      url + separator + (responseData as { id: string }).id,
      { method: 'DELETE' },
      world,
    );
  }
}

// Helper function to validate request body exists for PUT/POST
function validateRequestBody(method: string, request: unknown) {
  if (method === 'put' || method === 'post') {
    if (!request) {
      throw new Error(
        'Missing request body: you should set request before this step',
      );
    }
  }
}

When(
  'method {word}',
  async function (
    this: TestDataMemory,
    method: 'get' | 'post' | 'put' | 'delete',
  ) {
    this.method = method;
    if (!this.url) {
      throw new Error('Missing url: you should set url before this step');
    }

    validateRequestBody(method, this.request);

    const body = this.request;
    this.startTime = Date.now();

    // Handle special DELETE case with array response
    if (
      method === 'delete' &&
      !this.url.match(/[a-z,0-9,-]{36,36}$/gm) &&
      this.response?.data
    ) {
      await handleDeleteWithArrayResponse(this, this.url, this.response.data);
      debug(this, `method ${method} on : ${this.url}`);
    } else {
      // Handle normal API calls (GET, POST, PUT, DELETE)
      const headers = { ...this.headers };
      this.response = await query(
        this.url,
        {
          body,
          method: method.toUpperCase(),
          headers,
        },
        this,
      );
      this.responseTime = Date.now() - this.startTime;
      console.log(`API call took ${this.responseTime}ms`);
      debug(
        this,
        `method ${method} response: ${JSON.stringify(this.response?.data)}`,
      );
    }
  },
);

Then('status {int}', function (this: TestDataMemory, statusCode: number) {
  if (!this.response) {
    throw new Error(
      'Missing response: you should call "When method ..." first',
    );
  }
  console.log(`response is: ${JSON.stringify(this.response)}`);
  assert.equal(this.response.status, statusCode);
});

<<<<<<< HEAD
// Compare values
const compareValues = (
  source: any,
  target: any,
  dataMemory?: TestDataMemory,
) => {
  // Handle variable references with $ prefix
  let resolvedSource = source;
  if (typeof source === 'string' && source.startsWith('$') && dataMemory) {
    const variableName = source.slice(1); // Remove '$' prefix
    const variableValue = dataMemory.load(variableName);
    if (variableValue !== undefined) {
      resolvedSource = variableValue;
    }
  }

  if (resolvedSource === '#present') {
    assert.ok(target, `"${target}" is not defined or is null`);
  } else if (resolvedSource === '#null') {
    assert.ok(target === null, `"${target}" is not null`);
  } else if (resolvedSource === '#date') {
    assert.ok(
      (target as string).match(
        /(\d{4}-[01]\d-[0-3]\dT[0-2]\d:[0-5]\d:[0-5]\d\.\d+([+-][0-2]\d:[0-5]\d|Z))|(\d{4}-[01]\d-[0-3]\dT[0-2]\d:[0-5]\d:[0-5]\d([+-][0-2]\d:[0-5]\d|Z))|(\d{4}-[01]\d-[0-3]\dT[0-2]\d:[0-5]\d([+-][0-2]\d:[0-5]\d|Z))/,
      ),
      `"${target}" is not a date string`,
    );
  } else if (
    typeof resolvedSource === 'string' &&
    resolvedSource.startsWith('#regexp ')
  ) {
    const regexp = resolvedSource.replace('#regexp ', '');
    assert.ok(
      (target as string).match(regexp),
      `"${target}" is not match regexp ${regexp}`,
    );
  } else if (resolvedSource === '#ignore') {
    // do nothing
  } else if (resolvedSource === '#array') {
    assert.ok(Array.isArray(target), `"${target}" is not an array`);
  } else if (resolvedSource === '#object') {
    assert.ok(
      typeof target === 'object' && target !== null && !Array.isArray(target),
      `"${target}" is not an object`,
    );
  } else if (resolvedSource === '#boolean') {
    assert.ok(typeof target === 'boolean', `"${target}" is not a boolean`);
  } else if (resolvedSource === '#number') {
    assert.ok(typeof target === 'number', `"${target}" is not a number`);
  } else if (resolvedSource === '#string') {
    assert.ok(typeof target === 'string', `"${target}" is not a string`);
  } else if (resolvedSource === '#uuid') {
    assert.ok(
      (target as string).match(
        /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i,
      ),
      `"${target}" is not a uuid`,
    );
  } else {
    assert.equal(resolvedSource, target);
=======
// Helper function to validate special pattern values
function validateSpecialPattern(pattern: string, target: any): void {
  switch (pattern) {
    case '#notnull':
      assert.ok(target, `"${target}" is not defined or is null`);
      break;
    case '#null':
      assert.ok(target === null, `"${target}" is not null`);
      break;
    case '#date':
      assert.ok(
        (target as string).match(
          /(\d{4}-[01]\d-[0-3]\dT[0-2]\d:[0-5]\d:[0-5]\d\.\d+([+-][0-2]\d:[0-5]\d|Z))|(\d{4}-[01]\d-[0-3]\dT[0-2]\d:[0-5]\d:[0-5]\d([+-][0-2]\d:[0-5]\d|Z))|(\d{4}-[01]\d-[0-3]\dT[0-2]\d:[0-5]\d([+-][0-2]\d:[0-5]\d|Z))/,
        ),
        `"${target}" is not a date string`,
      );
      break;
    case '#array':
      assert.ok(Array.isArray(target), `"${target}" is not an array`);
      break;
    case '#object':
      assert.ok(
        target && typeof target === 'object',
        `"${target}" is not an object`,
      );
      break;
    case '#boolean':
      assert.ok(typeof target === 'boolean', `"${target}" is not a boolean`);
      break;
    case '#number':
      assert.ok(typeof target === 'number', `"${target}" is not a number`);
      break;
    case '#string':
      assert.ok(
        target !== undefined && target !== null && typeof target === 'string',
        `"${target}" is not a string`,
      );
      break;
    case '#uuid':
      assert.ok(
        target &&
          typeof target === 'string' &&
          (target as string).match(/[a-z,0-9,-]{36,36}$/gm),
        `"${target}" is not a uuid`,
      );
      break;
    case '#optional':
      // Allow undefined/null values - skip validation
      break;
    case '#ignore':
      // do nothing
      break;
    default:
      throw new Error(`Unknown pattern: ${pattern}`);
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  }
}

// Compare values
const compareValues = (
  source: any,
  target: any,
  dataMemory?: TestDataMemory,
) => {
  // Handle variable references with $ prefix
  let resolvedSource = source;
  if (typeof source === 'string' && source.startsWith('$') && dataMemory) {
    const variableName = source.slice(1);
    const variableValue = dataMemory.load(variableName);
    if (variableValue !== undefined) {
      resolvedSource = variableValue;
    }
  }

  // Handle special patterns
  if (typeof resolvedSource === 'string' && resolvedSource.startsWith('#')) {
    // Handle regexp pattern
    if (resolvedSource.startsWith('#regexp ')) {
      const regexp = resolvedSource.replace('#regexp ', '');
      assert.ok(
        (target as string).match(regexp),
        `"${target}" is not match regexp ${regexp}`,
      );
      return;
    }

    // Handle other special patterns
    try {
      validateSpecialPattern(resolvedSource, target);
      return;
    } catch (e) {
      // If not a known pattern, fall through to equality check
      if (e instanceof Error && e.message.startsWith('Unknown pattern')) {
        // Continue to equality check
      } else {
        throw e;
      }
    }
  }

  // Default equality check
  assert.equal(resolvedSource, target);
};

// Compare objects, using properties in source only
const compareObjects = (
  source: any,
  target: any,
  path = '',
  dataMemory?: TestDataMemory,
) => {
  if (Array.isArray(source)) {
    // Ensure target is also an array
    assert.ok(
      Array.isArray(target),
      `Expected array at ${path}, but got ${typeof target}`,
    );

    // Check if source has pattern elements like ["#string"]
    source.forEach((el, index) => {
<<<<<<< HEAD
      compareObjects(
        el,
        (target as unknown[])[index],
        `${path}[${index}]`,
        dataMemory,
      );
    });
  } else {
    Object.keys(source as Record<string, unknown>).forEach((key) => {
      if (source[key] && typeof source[key] === 'object') {
        compareObjects(source[key], target[key], `${path}.${key}`, dataMemory);
      } else {
        compareValues(source[key], target[key], dataMemory);
=======
      if (typeof el === 'string' && el.startsWith('#')) {
        // This is a pattern, validate each target element against it
        if (target.length > 0) {
          target.forEach((targetEl: any) => {
            compareValues(el, targetEl, dataMemory);
          });
        }
      } else if (el && typeof el === 'object' && !Array.isArray(el)) {
        // This is a nested object, compare recursively
        compareObjects(el, target[index], `${path}[${index}]`, dataMemory);
      } else {
        // This is a primitive value, compare directly
        compareValues(el, target[index], dataMemory);
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
      }
    });
  } else if (
    source &&
    typeof source === 'object' &&
    typeof source !== 'string'
  ) {
    Object.keys(source as Record<string, unknown>).forEach((key) => {
      // Skip validation if the target field doesn't exist (undefined)
      if (target && target[key] === undefined) {
        return; // Skip this field validation
      }

      if (
        source[key] &&
        typeof source[key] === 'object' &&
        !Array.isArray(source[key]) &&
        typeof source[key] !== 'string'
      ) {
        compareObjects(source[key], target[key], `${path}.${key}`, dataMemory);
      } else {
        compareValues(source[key], target[key], dataMemory);
      }
    });
  } else {
    // If source is a string or primitive, compare directly
    compareValues(source, target, dataMemory);
  }
};

// Evaluate JSON provided
const evalObject = (
  dataMemory: TestDataMemory,
  fragment: any,
  source: any,
  path = '',
) => {
  if (Array.isArray(fragment)) {
    fragment.forEach((el, index) => {
      evalObject(dataMemory, el, source, `${path}[${index}]`);
    });
  } else {
    Object.keys(fragment as Record<string, unknown>).forEach((key) => {
      if (fragment[key] && typeof fragment[key] === 'object') {
        evalObject(
          dataMemory,
          fragment[key],
          source,
          path ? `${path}.${key}` : key,
        );
      } else {
        const val = evalVariable(dataMemory, fragment[key]);
        set(source, path ? `${path}.${key}` : key, val);
      }
    });
  }
};

// Evaluate variable
const evalVariable = (
  dataMemory: TestDataMemory,
  variable: string,
): unknown => {
  // If it is not a string, then it cannot be substituted, return raw
  if (typeof variable !== 'string') return variable;
  if (variable.match(/^#\([^#]+\)#$/gm)) {
    // Inline javascript found, evaluate
    return evalVariable(
      dataMemory,
      variable.substring(2).slice(0, -2),
    ) as string;
  }
  if (variable.startsWith('response')) {
    // Variable references response
    if (!dataMemory.response) {
      throw new Error('Missing response: you should call api before this step');
    }
    // If the matcher contains response, then fetch data from response
    return extractFromResponse(dataMemory.response?.data, variable);
  }
  if (variable.startsWith('request')) {
    // Variable references request
    if (!dataMemory.request) {
      throw new Error('Missing request: you should call api before this step');
    }
    // If the matcher contains response, then fetch data from response
    return extractFromRequest(dataMemory.request, variable);
  }
  if (variable.startsWith('date.')) {
    // Variable references a date
    //biome-ignore lint: use eval for user input
    return eval(`dataMemory.${variable}`);
  }
  if (variable.startsWith('random(') && variable.endsWith(')')) {
    const random = Math.floor(Math.random() * 10 ** 9);
    // Variable references a date
    return `${variable.slice(7, -1)}${random}`;
  }

  // Looks into the custom world for the variable
  const dotIndex = variable.indexOf('.');
  const bracketIndex = variable.indexOf('[');
  const spaceIndex = variable.indexOf(' ');
  if ((dotIndex > 0 || bracketIndex > 0) && spaceIndex < 0) {
    // We need to fetch deep into the value using an xpath
    if (dotIndex > 0 && bracketIndex > 0) {
      if (dotIndex < bracketIndex) {
        const [m, ...rest] = variable.split('.');
        if (!dataMemory.check(m)) {
          return variable;
        }
        return get(dataMemory.load(m), rest.join('.'));
      }
      const [m, ...rest] = variable.split('[');
      if (!dataMemory.check(m)) {
        return variable;
      }
      return get(dataMemory.load(m), rest.join('['));
    }
    const separator = dotIndex > 0 ? '.' : '[';
    const [m, ...rest] = variable.split(separator);
    if (!dataMemory.check(m)) {
      return variable;
    }
    return get(dataMemory.load(m), rest.join(separator));
  }
  try {
    return dataMemory.load(variable);
  } catch (e) {
    return variable;
  }
};

// Only compare the provided properties, not deepEqual
function looseCompareResponse(
  this: TestDataMemory,
  matcher: string,
  jsonOrStringOrDatatable: unknown,
) {
  if (!this.response) {
    throw new Error(
      'Missing response: you should call "When method ..." first',
    );
  }
  const res = evalVariable(this, matcher);

  if (jsonOrStringOrDatatable instanceof DataTable) {
    // We are handling a datatable
    jsonOrStringOrDatatable.raw().forEach(([key, value]) => {
      compareValues(evalVariable(this, value), get(res, key), this);
    });
  } else if (
    // inline JSON or coming from fixture
    Array.isArray(jsonOrStringOrDatatable) ||
    (jsonOrStringOrDatatable && typeof jsonOrStringOrDatatable === 'object')
  ) {
    compareObjects(jsonOrStringOrDatatable, res, '', this);
  } else if (
    /* Doc strings handling for prettified JSON
     * """"
     * {
     *   a: 1
     * }
     * """"
     * */
    typeof jsonOrStringOrDatatable === 'string' &&
    jsonOrStringOrDatatable.trim().startsWith('{') &&
    jsonOrStringOrDatatable.trim().endsWith('}')
  ) {
    compareObjects(JSON.parse(jsonOrStringOrDatatable), res, '', this);
  } else {
    compareValues(jsonOrStringOrDatatable, res, this);
  }
}

// Compare to JSON file content
Then('match {} == {fixture}', looseCompareResponse);

// Compare to inline JSON
Then('match {} == {json}', looseCompareResponse);

Then('match {} == {string}', looseCompareResponse);

Then('match {} == {int}', looseCompareResponse);

// Boolean validation with variable reference step definition
Then(
  /^match (.+) == \$(\w+)$/,
  function (this: TestDataMemory, matcher: string, variableName: string) {
    if (!this.response) {
      throw new Error(
        'Missing response: you should call "When method ..." first',
      );
    }

    // Debug: Log the matching process
    if (process.env.DEBUG) {
      console.log(
        `🐛 DEBUG: Matching "${matcher}" against variable "$${variableName}"`,
      );
    }

    // Get the expected value from the stored variable
    const expectedValue = this.load(variableName);
    if (expectedValue === undefined) {
      throw new Error(`Variable "${variableName}" not found in context`);
    }

    if (process.env.DEBUG) {
      console.log(
        `🐛 DEBUG: Expected value from $${variableName}: ${JSON.stringify(expectedValue)} (type: ${typeof expectedValue})`,
      );
    }

    // Get the actual value from the response
    const actualValue = evalVariable(this, matcher);

    if (process.env.DEBUG) {
      console.log(
        `🐛 DEBUG: Actual value from ${matcher}: ${JSON.stringify(actualValue)} (type: ${typeof actualValue})`,
      );
      console.log(
        `🐛 DEBUG: Comparison: ${JSON.stringify(actualValue)} === ${JSON.stringify(expectedValue)}`,
      );
    }

    // Compare the values
    assert.strictEqual(
      actualValue,
      expectedValue,
      `Expected ${matcher} to equal variable $${variableName} (${expectedValue}), but got ${actualValue}`,
    );

    // Log successful validation
    if (process.env.DEBUG) {
      console.log(
        `✅ DEBUG: Successfully validated that ${matcher} equals variable $${variableName} (${expectedValue})`,
      );
    }

    if (this.attach) {
      this.attach(
        `Successfully validated that ${matcher} equals variable $${variableName} (${expectedValue})`,
        'text/plain',
      );
    }
  },
);

// Compare to Cucumber Datatable
Then('match {} ==', looseCompareResponse);

/**
 * Step definition to validate that a response field is an array
 * Usage: Then match response is array
 */
Then('match {} is array', function (this: TestDataMemory, matcher: string) {
  if (!this.response) {
    throw new Error(
      'Missing response: you should call "When method ..." first',
    );
  }
  try {
    const res = evalVariable(this, matcher);

    assert.ok(
      Array.isArray(res),
      `Expected ${matcher} to be an array, but got ${typeof res}: ${JSON.stringify(res)}`,
    );

    // Log successful validation
    if (process.env.DEBUG) {
      console.log(
        `Successfully validated that ${matcher} is an array with ${res.length} elements`,
      );
    }

    if (this.attach) {
      this.attach(
        `Successfully validated that ${matcher} is an array with ${res.length} elements`,
        'text/plain',
      );
    }
  } catch (err) {
    const errorMessage = `Validation failed for matcher "${matcher}": ${err instanceof Error ? err.message : err}`;
    if (this.attach) {
      this.attach(errorMessage, 'text/plain');
    }
    throw new Error(errorMessage);
  }
});

When(
  'I randomize the building request for "buildingName", "mapSpaeXRefId" field',
  function (this: TestDataMemory) {
    if (
      this.request &&
      !(this.request instanceof FormData) &&
      this.request.space
    ) {
      this.request.name = `building${Math.floor(Math.random() * 9999999)}`;
      (this.request.space as Record<string, unknown>).mapSpaceXRefId =
        `TEST-BUILDING${Math.floor(Math.random() * 9999999)}`;
      this.request.mapSpaceXRefId = `TEST-BUILDING${Math.floor(
        Math.random() * 9999999,
      )}`;
    }
  },
);

When(
  'I updated the request for {string} field',
  function (this: TestDataMemory, key: string) {
    const replaceKeyValue = (obj: any, keyToReplace: string, newValue: any) => {
      Object.keys(obj).forEach((k) => {
        if (k === keyToReplace) {
          obj[k] = newValue;
        } else if (typeof obj[k] === 'object') {
          replaceKeyValue(obj[k], keyToReplace, newValue);
        }
      });
    };

    const newValue = `${key}${Math.floor(Math.random() * 9999999)}`;
    replaceKeyValue(this.request, key, newValue);
  },
);

Given(
  'I randomize the request for {string} and {string} fields',
  function (this: TestDataMemory, field1: string, field2: string) {
    // Generate a random value
    const randomValue = `TestValue${Math.floor(Math.random() * 9999999)}`;

    if (!(this.request instanceof FormData) && this.request) {
      this.request[field1] = randomValue;

      // If field2 should have the same random value as field1
      this.request[field2] = randomValue;
    }
  },
);

When(
  'I updated the request for {string} field prepended with {string}',
  function (this: TestDataMemory, key: string, string2: string) {
    const replaceKeyValue = (obj: any, keyToReplace: string, newValue: any) => {
      Object.keys(obj).forEach((k) => {
        if (k === keyToReplace) {
          obj[k] = newValue;
        } else if (typeof obj[k] === 'object') {
          replaceKeyValue(obj[k], keyToReplace, newValue);
        }
      });
    };

    // Replace 'card' with string2 in the newValue
    const newValue = `${string2}.${key.toUpperCase()}${Math.floor(Math.random() * 9999999)}`;
    replaceKeyValue(this.request, key, newValue);

    console.log(JSON.stringify(this.request));
  },
);

When(
  'I updated the new request keys {string} and {string} with the values from the past response key {string} and {string}',
  function (
    this: TestDataMemory,
    key1: string,
    key2: string,
    responseKey1: string,
    responseKey2: string,
  ) {
    // Assuming `this.response` holds the last response object
    // And `this.request` is the object for the new request

    if (
      !(this.request instanceof FormData) &&
      this.request &&
      this.response?.data
    ) {
      // Assign the value from the previous response to the new request keys
      if (typeof this.response.data === 'object') {
        this.request[key1] = (this.response.data as Record<string, unknown>)[
          responseKey1
        ];
        this.request[key2] = (this.response.data as Record<string, unknown>)[
          responseKey2
        ];
      }
    } else {
      throw new Error('No previous response found');
    }
  },
);

Then(
  /^match response\.(.+?) (!=|>|<|>=|<=) (.+)$/,

  function (
    this: TestDataMemory,

    fieldPath: string,

    operator: string,

    value: string,
  ) {
    operatorBasedValidateField.call(this, fieldPath, operator, value);
  },
);

const operatorBasedValidateField = function (
  this: TestDataMemory,

  fieldPath: string,

  operator: string,

  value: string | number,
) {
  const fieldValue = get(this.response?.data, fieldPath);

  if (fieldValue === undefined) {
    throw new Error(`Field "${fieldPath}" not found in the response.`);
  }

  // Determine value type for validation

  const isNumericValue = !Number.isNaN(Number(value));

  const parsedValue = isNumericValue ? Number(value) : value;

  // Perform the validation based on the provided operator

  switch (operator) {
    case '!=':
      assert.notStrictEqual(
        fieldValue,

        parsedValue,

        `Expected "${fieldPath}" to be not equal to "${parsedValue}", but got "${fieldValue}"`,
      );

      break;

    case '>':
      if (typeof fieldValue !== 'number' || typeof parsedValue !== 'number') {
        throw new Error(`Operator ">" is only supported for numeric fields.`);
      }

      assert.ok(
        fieldValue > parsedValue,

        `Expected "${fieldPath}" to be greater than "${parsedValue}", but got "${fieldValue}"`,
      );

      break;

    case '<':
      if (typeof fieldValue !== 'number' || typeof parsedValue !== 'number') {
        throw new Error(`Operator "<" is only supported for numeric fields.`);
      }

      assert.ok(
        fieldValue < parsedValue,

        `Expected "${fieldPath}" to be less than "${parsedValue}", but got "${fieldValue}"`,
      );

      break;

    case '>=':
      if (typeof fieldValue !== 'number' || typeof parsedValue !== 'number') {
        throw new Error(`Operator ">=" is only supported for numeric fields.`);
      }

      assert.ok(
        fieldValue >= parsedValue,

        `Expected "${fieldPath}" to be greater than or equal to "${parsedValue}", but got "${fieldValue}"`,
      );

      break;

    case '<=':
      if (typeof fieldValue !== 'number' || typeof parsedValue !== 'number') {
        throw new Error(`Operator "<=" is only supported for numeric fields.`);
      }

      assert.ok(
        fieldValue <= parsedValue,

        `Expected "${fieldPath}" to be less than or equal to "${parsedValue}", but got "${fieldValue}"`,
      );

      break;

    default:
      throw new Error(`Unsupported operator: "${operator}"`);
  }
};

//Step def to handle URL with query params

Given(
  'url {string} with query parameters {json}',
  function (
    this: TestDataMemory,
    baseUrl: string,
    queryParams: Record<string, any>,
  ) {
    if (!baseUrl) {
      throw new Error('Base URL is required');
    }

    // Initialize or reset the URL
    this.url = baseUrl;

    // Construct query string dynamically
    const queryString = Object.entries(queryParams)
      .map(([key, value]) => {
        let resolvedValue = value;

        // Handle dynamic variables from the context if prefixed with "$"
        if (typeof value === 'string' && value.startsWith('$')) {
          const variableName = value.slice(1); // Remove '$' prefix
          if (this.check(variableName)) {
            resolvedValue = this.load(variableName);
          } else {
            throw new Error(
              `Dynamic value for parameter '${key}' is undefined or not found in the context`,
            );
          }
        }

        // Validate the resolved value
        if (
          typeof resolvedValue !== 'string' &&
          typeof resolvedValue !== 'number' &&
          typeof resolvedValue !== 'boolean'
        ) {
          throw new Error(
            `Invalid parameter type for '${key}': expected string, number, or boolean, but got ${typeof resolvedValue}`,
          );
        }

        return `${encodeURIComponent(key)}=${encodeURIComponent(resolvedValue)}`;
      })
      .join('&');

    // Append the query string to the base URL
    this.url += this.url.includes('?') ? `&${queryString}` : `?${queryString}`;

    // Debug the final URL
    console.log(`Final URL with query parameters: ${this.url}`);
  },
);

//Step def to handle URL with path parameters and query parameters (alternative syntax)
Given(
  'endpoint {string} with path parameters {json} and query parameters {json}',
  function (
    this: TestDataMemory,
    baseUrl: string,
    pathParams: Record<string, any>,
    queryParams: Record<string, any>,
  ) {
    if (!baseUrl) {
      throw new Error('Base URL is required');
    }

    // Initialize the URL
    let processedUrl = baseUrl;

    // Process each path parameter and replace in the URL
    Object.entries(pathParams).forEach(([key, value]) => {
      let resolvedValue = value;

      // Handle dynamic variables from the context if prefixed with "$"
      if (typeof value === 'string' && value.startsWith('$')) {
        const variableName = value.slice(1); // Remove '$' prefix
        if (this.check(variableName)) {
          resolvedValue = this.load(variableName);
        } else {
          throw new Error(
            `Dynamic value for path parameter '${key}' is undefined or not found in the context`,
          );
        }
      }

      // Validate the resolved value
      if (
        typeof resolvedValue !== 'string' &&
        typeof resolvedValue !== 'number' &&
        typeof resolvedValue !== 'boolean'
      ) {
        throw new Error(
          `Invalid parameter type for '${key}': expected string, number, or boolean, but got ${typeof resolvedValue}`,
        );
      }

      // Replace placeholder in URL with actual value
      // Support both :paramName and {paramName} formats
      const colonPlaceholder = `:${key}`;
      const bracesPlaceholder = `{${key}}`;

      if (processedUrl.includes(colonPlaceholder)) {
        processedUrl = processedUrl.replace(
          colonPlaceholder,
          encodeURIComponent(String(resolvedValue)),
        );
      } else if (processedUrl.includes(bracesPlaceholder)) {
        processedUrl = processedUrl.replace(
          bracesPlaceholder,
          encodeURIComponent(String(resolvedValue)),
        );
      } else {
        throw new Error(
          `Path parameter '${key}' placeholder not found in URL. Expected ':${key}' or '{${key}}' in the URL.`,
        );
      }
    });

    // Construct query string dynamically
    const queryString = Object.entries(queryParams)
      .map(([key, value]) => {
        let resolvedValue = value;

        // Handle dynamic variables from the context if prefixed with "$"
        if (typeof value === 'string' && value.startsWith('$')) {
          const variableName = value.slice(1); // Remove '$' prefix
          if (this.check(variableName)) {
            resolvedValue = this.load(variableName);
          } else {
            throw new Error(
              `Dynamic value for query parameter '${key}' is undefined or not found in the context`,
            );
          }
        }

        // Validate the resolved value
        if (
          typeof resolvedValue !== 'string' &&
          typeof resolvedValue !== 'number' &&
          typeof resolvedValue !== 'boolean'
        ) {
          throw new Error(
            `Invalid parameter type for '${key}': expected string, number, or boolean, but got ${typeof resolvedValue}`,
          );
        }

        return `${encodeURIComponent(key)}=${encodeURIComponent(resolvedValue)}`;
      })
      .join('&');

    // Append the query string to the processed URL
    processedUrl += processedUrl.includes('?')
      ? `&${queryString}`
      : `?${queryString}`;

    // Set the final URL
    this.url = processedUrl;

    // Debug the final URL
    console.log(`Final URL with path and query parameters: ${this.url}`);
  },
);

/**
 * Recursively searches for a file by name in a given directory and its subdirectories.
 * @param {string} dir - The base directory to start the search.
 * @param {string} fileName - The name of the file to search for.
 * @returns {string | null} - The full path to the file if found, otherwise null.
 */
function findFileByName(dir: string, fileName: string): string | null {
  const files = readdirSync(dir);
  //console.log(`Searching in directory: ${dir}`); // Log directory being searched

  for (const file of files) {
    const filePath = path.join(dir, file);
    const stat = statSync(filePath);

    if (stat.isDirectory()) {
      //console.log(`Entering subdirectory: ${filePath}`); // Log subdirectory
      const result = findFileByName(filePath, fileName);
      if (result) return result;
    } else if (file === fileName) {
      console.log(`File found: ${filePath}`); // Log file found
      return filePath;
    }
  }
  return null;
}

Given(/^request \[(.*)\]$/, function (payloadString: string) {
  // Convert the payloadString into a valid JSON array
  const formattedPayload = `[${payloadString}]`;
  try {
    const payload = JSON.parse(formattedPayload);
    if (Array.isArray(payload)) {
      this.request = payload; // Assign the JSON array to the request
      console.log(`Resolved payload: ${JSON.stringify(this.request)}`);
    } else {
      throw new Error('Invalid payload format: Expected a JSON array.');
    }
  } catch (error) {
    if (error instanceof Error) {
      console.error('Error parsing JSON array payload:', error.message);
    } else {
      console.error('Error parsing JSON array payload:', error);
    }
    throw new Error('Invalid JSON array payload format.');
  }
});

//create a similar step def to handle request from a json file. Request payload contains an array of objects and structured as a JSON array.
//The file path is relative to the project root directory.
//The file path is provided as a string in the step definition. Given request 'identityIDs.json
Given(/^request '(.*)'$/, function (filePath: string) {
  // Resolve the file path
  //const resolvedFilePath = findFileByName(process.cwd(), filePath);
  const resolvedFilePath = findFileByName(
    path.join(process.cwd(), 'tests/fixtures'),
    filePath,
  );

  if (resolvedFilePath) {
    try {
      const fileContent = fs.readFileSync(resolvedFilePath, 'utf8');
      const payload = JSON.parse(fileContent);
      if (Array.isArray(payload)) {
        this.request = payload; // Assign the JSON array to the request
        console.log(`Resolved payload: ${JSON.stringify(this.request)}`);
      } else {
        throw new Error('Invalid payload format: Expected a JSON array.');
      }
    } catch (error) {
      if (error instanceof Error) {
        console.error('Error parsing JSON array payload:', error.message);
      } else {
        console.error('Error parsing JSON array payload:', error);
      }
      throw new Error('Invalid JSON array payload format.');
    }
  } else {
    throw new Error(`File not found: ${filePath}`);
  }
});

Then(
  'response time <= {int}',
  function (this: TestDataMemory, expectedTime: number) {
    const actualTime = this.responseTime;

    if (actualTime === undefined) {
      throw new Error(
        'Response time is not captured. Ensure it is being measured correctly.',
      );
    }

    const actualTimeInSeconds = (actualTime / 1000).toFixed(2);
    const expectedTimeInSeconds = (expectedTime / 1000).toFixed(2);

    //call generateResponseTimeVisualization for the expected response time
    generateResponseTimeVisualization(
      this,
      expectedTime,
      'blue',
      `Expected Response Time: <= ${expectedTimeInSeconds} seconds`,
    );

    if (actualTime > expectedTime) {
      // Create an image or snapshot of the visualization for the actual response time
      generateResponseTimeVisualization(
        this,
        actualTime,
        'red',
        `Actual Response Time: ${actualTimeInSeconds} seconds`,
      );
      throw new Error(
        `Response time validation failed: Expected <= ${expectedTimeInSeconds} seconds, but got ${actualTimeInSeconds} seconds.`,
      );
    }
    // biome-ignore lint/style/noUselessElse: <explanation>
    else {
      //visualization for the actual response time
      // Create an image or snapshot of the visualization for the actual response time
      generateResponseTimeVisualization(
        this,
        actualTime,
        'green',
        `Actual Response Time: ${actualTimeInSeconds} seconds`,
      );
    }
  },
);

// Function to generate a random string of the specified length
const generateRandomString = (length: number): string => {
  const characters = '0123456789abcdef';
  let result = '';
  for (let i = 0; i < length; i++) {
    result += characters.charAt(Math.floor(Math.random() * characters.length));
  }
  return result;
};

// Step definition to generate and save the payload
Given(
  'generate random payload with {int} records and save to {string}',
  (numberOfRecords: number, relativeFilePath: string) => {
    const recordLength = 24; // Length of "0552553017363c269a7c2931"
    const payload = Array.from({ length: numberOfRecords }, () =>
      generateRandomString(recordLength),
    );

    const absolutePath = path.resolve(
      process.cwd(),
      'tests/fixtures',
      relativeFilePath,
    );
    const dir = path.dirname(absolutePath);

    // Ensure the directory exists
    if (!fs.existsSync(dir)) {
      fs.mkdirSync(dir, { recursive: true });
    }

    // Write the payload to the file
    fs.writeFileSync(absolutePath, JSON.stringify(payload, null, 2));
  },
);

// Then('response contains text {string}', async function (expectedText: string) {
//   if (!this.response?.body) {
//     throw new Error('Response body is not available for validation.');
//   }
//   const responseText = await this.response.text();
//   if (typeof responseText !== 'string') {
//     throw new Error(
//       'Response body is not a string. Ensure the API response is returning raw text.',
//     );
//   }
//   if (!responseText.toLowerCase().includes(expectedText.toLowerCase())) {
//     throw new Error(
//       `Expected response text to contain "${expectedText}" but received "${responseText}"`,
//     );
//   }
//   console.log(
//     `Successfully validated that the response contains the expected text: "${expectedText}"`,
//   );
// });

Then('response contains text {string}', async function (expectedText: string) {
  if (!this.response?.body) {
    throw new Error('Response body is not available for validation.');
  }

  let responseText: string;

  // Ensure the response is only read once
  if (!this.responseBody) {
    try {
      // Try to parse response as JSON first
      const responseJson = await this.response.json();
      if (typeof responseJson === 'object' && responseJson.text) {
        responseText = responseJson.text;
      } else {
        responseText = JSON.stringify(responseJson);
      }
    } catch (error) {
      // If parsing as JSON fails, read it as text
      responseText = await this.response.text();
    }
    // Store the parsed response to avoid multiple reads
    this.responseBody = responseText;
  } else {
    responseText = this.responseBody;
  }

  if (typeof responseText !== 'string') {
    throw new Error('Response body is not a valid string.');
  }

  // Normalize line breaks and whitespace for better matching, replacing 'from' and 'to' with placeholders
  const normalizedResponseText = responseText
    .replace(/\s+/g, ' ')
    .replace(/\b(from|to)\b/g, 'REPLACED')
    .toLowerCase();
  console.log(`Actual response text: "${responseText}"`);
  const normalizedExpectedText = expectedText
    .replace(/\s+/g, ' ')
    .replace(/\b(from|to)\b/g, 'REPLACED')
    .toLowerCase();

  if (!normalizedResponseText.includes(normalizedExpectedText)) {
    throw new Error(
      `Expected response text to contain "${expectedText}" but it was not found.`,
    );
  }

  console.log(
    `Successfully validated that the response contains the expected text: "${expectedText}"`,
  );

  if (this.attach) {
    this.attach(
      `Successfully validated that the response contains the expected text: "${expectedText}"`,
      'text/plain',
    );
  }
});

function generateResponseTimeVisualization(
  world: TestDataMemory,
  time: number,
  fillColor: string,
  fillText: string,
) {
  const canvas = createCanvas(400, 50);
  const ctx = canvas.getContext('2d');

  // Draw the background
  ctx.fillStyle = 'lightgray';
  ctx.fillRect(0, 0, 400, 50);

  // Draw the actual response time bar
  ctx.fillStyle = fillColor;
  ctx.fillRect(0, 0, Math.min(time, 400), 50);

  // Draw the text
  ctx.fillStyle = 'white';
  ctx.font = '20px Arial';
  ctx.textAlign = 'center';
  ctx.fillText(fillText, 200, 30);

  // Convert the canvas to a data URL
  const dataUrl = canvas.toDataURL();

  // Attach the image to the report
  if (world.attach) {
    const base64Data = dataUrl.replace(/^data:image\/png;base64,/, '');
    world.attach(Buffer.from(base64Data, 'base64'), 'image/png');
  }
}

// Debug step to inspect variables and response
Then(
  'debug variable {word}',
  function (this: TestDataMemory, variableName: string) {
    const value = this.load(variableName);
    console.log(`🔍 DEBUG VARIABLE "${variableName}":`, {
      value: value,
      type: typeof value,
      isUndefined: value === undefined,
      isNull: value === null,
      jsonString: JSON.stringify(value),
    });
  },
);

Then('debug response', function (this: TestDataMemory) {
  console.log('🔍 DEBUG RESPONSE:', {
    status: this.response?.status,
    data: JSON.stringify(this.response?.data, null, 2),
  });
});
