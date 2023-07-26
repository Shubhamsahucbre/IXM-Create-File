/**
 * Simple REST client, based on Fetch API
 *
 * @author yann.combarnous@cbre.com
 */
import { getToken } from './authentication';

class ApiError extends Error {
  status?: number;
  url?: string;

  // eslint-disable-next-line camelcase
  constructor(error: string, status?: number, url?: string) {
    // eslint-disable-next-line camelcase
    super(error);
    this.url = url;
    this.status = status;
  }
}

const TIMEOUT = 60_000;

/**
 * @private
 * Add tokens to headers
 *
 * @param headers request headers
 * @param tokens authentication tokens
 */
const addHostHeaders = (
  headers: Record<string, unknown> = {},
  tokens?: Record<string, string>,
) => {
  if (tokens) {
    headers.Authorization = tokens.accessToken ?? '';
    headers['x-calendar-provider'] = tokens.calendarProvider ?? '';
    headers['x-booking-provider'] = tokens.bookingProvider ?? '';
    if (tokens.idToken && tokens.idToken.length > 1) {
      headers['x-id-token'] = tokens.idToken ?? '';
      headers['x-provider'] = tokens.idProvider ?? '';
    }
  }
};

/**
 * @private processes and format api response
 */
const processResponse = async <T>(
  method = '',
  url: string,
  response: Response,
): Promise<Response & { data?: T }> => {
  if (response.ok) {
    const res = response.clone() as Response & { data?: T };
    try {
      const body = await response.clone().text();
      if (body) res.data = (await response.json()) as T;
    } catch (e) {
      console.error(e);
    }
    return res;
  } else {
    let error;
    try {
      error = await response.text();
      error = ((JSON.parse(error) as Record<string, unknown>).message ??
        error) as string;
    } catch {
      // Do nothing
    }
    return Promise.reject(
      new ApiError(
        `${method} ${url} - ${error ?? 'Unknown API error'}`,
        response.status,
        url,
      ),
    );
  }
};

/**
 * @public
 * Send query to host api
 *
 * @param endpoint endpoint to send query to
 * @param options options for query, same as fetch options, plus 3 Host-specific ones:
 *                  - id: to fetch a resource by id, just appends the id before the query string starts
 *                  - queryString: the query string for the query
 *                  - urlParams: some endpoint require substitution variables, which can be passed here
 */
export const query = async <T>(
  urlOrPath: string,
  {
    body,
    headers,
    ...rest
  }: Omit<RequestInit, 'body'> & {
    body?: Record<string, unknown> | Record<string, unknown>[] | FormData;
  },
) => {
  if (!process.env.BASEURL) {
    throw new Error('Missing env variable BASEURL');
  }

  // Construct base url
  const url = urlOrPath.startsWith('https://')
    ? urlOrPath
    : `${process.env.BASEURL}${urlOrPath}`;

  // Add headers
  const newHeaders: Record<string, unknown> = {
    ...headers,
    'api-version':
      urlOrPath.startsWith('/space') ||
      urlOrPath.startsWith('/tag') ||
      urlOrPath.startsWith('/device')
        ? '2.0'
        : '1.0',
  };
  if (!(body instanceof FormData)) {
    newHeaders['content-type'] = 'application/json';
  }

  const accessToken = await getToken();
  if (!accessToken) {
    throw new Error('Missing access token');
  }

  if (!(headers as Record<string, unknown>)?.['x-api-key']) {
    addHostHeaders(newHeaders, { accessToken: accessToken as string });
  }

  // Add other configuration
  const config: RequestInit = {
    ...rest,
    headers: newHeaders as HeadersInit,
  };

  // Add body
  if (body && body instanceof FormData) {
    config.body = body;
  } else if (body && config.method !== 'GET') {
    config.body = JSON.stringify(body);
  }

  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), TIMEOUT);

  // Fetch api response
  const response = await fetch(url, {
    signal: controller.signal,
    ...config,
  });
  clearTimeout(timer);

  return processResponse<T>(config.method, url, response);
};
