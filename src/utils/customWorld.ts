/**
 * Custom world to identify missing props
 *
 * https://github.com/cucumber/cucumber-js/blob/main/docs/support_files/world.md#custom-worlds
 *
 * @author yann.combarnous@cbre.com
 */

import { World } from '@cucumber/cucumber';
import { addMinutes, addHours, startOfDay, endOfDay } from 'date-fns';
import { roundToPreviousQuarter, roundToNextQuarter } from '../utils/date';

export class TestDataMemory extends World {
  private memory;
  public url?: string;
  public request?: Record<string, unknown> | FormData;
  public response?: Response & { data?: unknown };
  public method?: 'get' | 'post' | 'put' | 'delete';
  public headers: Record<string, string> = {};
  public date = {
    now: (props?: { decimals: number }) => {
      const { decimals = 3 } = props ?? {};
      const [date] = roundToPreviousQuarter(new Date())
        .toISOString()
        .split('.');
      if (decimals === 0) {
        return date + 'Z';
      }
      return date + '.' + '0'.repeat(decimals) + 'Z';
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

  constructor(options: any) {
    // eslint-disable-next-line @typescript-eslint/no-unsafe-argument
    super(options);
    this.memory = new Map();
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
