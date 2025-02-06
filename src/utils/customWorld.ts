/**
 * Custom world to identify missing props
 *
 * https://github.com/cucumber/cucumber-js/blob/main/docs/support_files/world.md#custom-worlds
 *
 * @author yann.combarnous@cbre.com
 */

import { World, IWorldOptions } from '@cucumber/cucumber';
import { addMinutes, addHours, startOfDay, endOfDay } from 'date-fns';
import { roundToPreviousQuarter, roundToNextQuarter } from '../utils/date';
import { Before, After } from '@cucumber/cucumber';

export class TestDataMemory extends World {
  private memory;
  public authClientId = 'abce679a-06c1-4ec7-8f11-3f396d860fc2';
  public authTenantId = '0159e9d0-09a0-4edf-96ba-a3deea363c28';
  public authRedirectPath = '/login';
  public namespace = 'host';
  public url?: string;
  public startTime?: number;
  public responseTime?: number;

  public request?: Record<string, unknown> | FormData;
  public response?: Response & { data?: unknown };
  public method?: 'get' | 'post' | 'put' | 'delete';
  public headers: Record<string, string> = {};

  public date = {
    now: (props?: { dateOnly?: boolean; decimals: number }) => {
      const { dateOnly, decimals = 3 } = props ?? {};
      const [date] = roundToPreviousQuarter(new Date())
        .toISOString()
        .split('.');
      if (dateOnly) {
        return date.split('T')[0];
      }
      if (decimals === 0) {
        return `${date}Z`;
      }
      return `${date}.${'0'.repeat(decimals)}Z`;
    },
    addHours: (hours: number) =>
      addHours(roundToNextQuarter(new Date()), hours).toISOString(),
    addMinutes: (minutes: number) =>
      addMinutes(roundToNextQuarter(new Date()), minutes).toISOString(),
    endOfDay: (date?: string) =>
      endOfDay(date ? new Date(date) : new Date()).toISOString(),
    startOfDay: (offsetHours = 0, date?: string) =>
      addHours(
        startOfDay(date ? new Date(date) : new Date()),
        offsetHours,
      ).toISOString(),
  };
  constructor(options: IWorldOptions<Record<string, unknown>>) {
    // eslint-disable-next-line @typescript-eslint/no-unsafe-argument
    super(options);
    this.memory = new Map<string, unknown>();
    const { parameters } = options;
    this.startTime = undefined; // Initialize startTime
    this.responseTime = undefined; // Initialize responseTime

    // If calling another feature, the previous world is serialized, so de-serialize it
    if (parameters) {
      Object.keys(parameters).forEach((key) => {
        switch (key) {
          case 'namespace':
            this.namespace = parameters[key] as string;
            break;
          case 'authClientId':
            this.authClientId = parameters[key] as string;
            break;
          case 'authTenantId':
            this.authTenantId = parameters[key] as string;
            break;
          case 'authRedirectPath':
            this.authRedirectPath = parameters[key] as string;
            break;
          case 'url':
            this.url = parameters[key] as string;
            break;
          case 'request':
            this.request = parameters[key] as
              | Record<string, unknown>
              | FormData;
            break;
          case 'response':
            this.response = parameters[key] as Response & { data?: unknown };
            break;
          case 'method':
            this.method = parameters[key] as 'get' | 'post' | 'put' | 'delete';
            break;
          case 'headers':
            this.headers = parameters[key] as Record<string, string>;
            break;
          default:
            this.save(key, parameters[key]);
        }
      });
    }
  }

  /**
   * Serializes world to pass as inline parameter when calling feature from a step
   * @returns serialized world
   */
  serialize(): string {
    const parameters = {} as Record<string, unknown>;
    ['url', 'request', 'response', 'method', 'headers'].forEach((key) => {
      parameters[key] = this[key as keyof this];
    });
    this.memory.forEach((value, key) => {
      parameters[key] = value;
    });
    return JSON.stringify(parameters);
  }

  /**
   * Store variable inside scenario to be available to all steps
   * @param key property key
   * @param value property value
   */
  save<T>(key: string, value: T): void {
    if (this.memory.has(key)) {
      throw new Error(
        `You tried to override "${key}" property. This is not allowed`,
      );
    }
    this.memory.set(key, value);
  }

  /**
   * Load scenario variable
   * @param key property key
   */
  load<T>(key: string): T {
    if (this.memory.has(key)) {
      return this.memory.get(key) as T;
    }
    throw new Error(
      `You tried to access ${key} property, but it does not exist.`,
    );
  }

  check(key: string) {
    return this.memory.has(key);
  }
}

Before(function (this: TestDataMemory) {
  this.startTime = undefined;
  this.responseTime = undefined;
});

After(function (this: TestDataMemory) {
  if (this.startTime !== undefined) {
    this.responseTime = Date.now() - this.startTime;
  } else {
    console.error('startTime is undefined. Ensure it is being set correctly.');
  }
});
