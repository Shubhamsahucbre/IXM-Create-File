/**
 * Date utils
 *
 * @author yann.combarnous@cbre.com
 */
import { roundToNearestMinutes, addMinutes, addHours } from 'date-fns';

/**
 * Get start and end time given a start time and duration
 * @param offsetHours duration in hours
 * @returns startTime and endTime in ISO format
 */
export const getStartEndTime = (start: Date, offsetHours: number) => {
  const startTime = start.toISOString();
  const endTime = new Date(addHours(start, offsetHours)).toISOString();
  return { startTime, endTime };
};

/**
 * Round date to nearest next quarter
 * @param date date to round
 * @returns rounded date
 */
export const roundToPreviousQuarter = (date: Date) => {
  const newDate = roundToNearestMinutes(date, { nearestTo: 15 });
  if (newDate > date) {
    return addMinutes(newDate, -15);
  }
  return newDate;
};

/**
 * Round date to nearest next quarter
 * @param date date to round
 * @returns rounded date
 */
export const roundToNextQuarter = (date: Date) => {
  const newDate = roundToNearestMinutes(date, { nearestTo: 15 });
  if (newDate < date) {
    return addMinutes(newDate, 15);
  }
  return newDate;
};

export const waitXSeconds = (numberSeconds: number) =>
  new Promise((resolve) => setTimeout(resolve, numberSeconds * 1_000));
