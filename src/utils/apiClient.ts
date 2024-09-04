/**
 * Simple REST client, based on Fetch API
 *
 * @author yann.combarnous@cbre.com
 */
import { getToken } from './authentication';
import { type TestDataMemory } from './customWorld';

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
  tokens?: Record<'access_token' | 'id_token', string>,
) => {
  if (tokens) {
    headers.Authorization = tokens.access_token ?? '';
    if (tokens.id_token && tokens.id_token.length > 1) {
      headers['x-id-token'] = tokens.id_token ?? '';
    }
  }
};

/**
 * @private processes and format api response
 */
const processResponse = async <T>(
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
  }
  const res = response.clone() as Response & { data?: T };
  let body = '';
  try {
    body = await response.clone().text();
    if (body) res.data = (await response.json()) as T;
  } catch (e) {
    res.data = body as T;
  }
  return res;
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
  world: TestDataMemory,
) => {
  if (!process.env.BASEURL) {
    throw new Error('Missing env variable BASEURL');
  }

  // Construct base url
  const baseUrl = `${process.env.BASEURL}${world.namespace === 'ixm' ? '/ixm' : ''}`;
  const url = urlOrPath.startsWith('https://')
    ? urlOrPath
    : `${baseUrl}${urlOrPath}`;

  // Add headers
  const newHeaders: Record<string, unknown> = {
    'api-version':
      urlOrPath.startsWith('/space') ||
      urlOrPath.startsWith('/tag') ||
      urlOrPath.startsWith('/device')
        ? '2.0'
        : '1.0',
    ...headers,
  };
  if (!(body instanceof FormData)) {
    newHeaders['content-type'] = 'application/json';
  }

  const { access_token, id_token } = await getToken(
    world.authClientId,
    world.authTenantId,
    world.authRedirectPath,
  );
  if (!access_token || !id_token) {
    throw new Error('Missing access or id token');
  }

  // Only attach token if querying CBRE APIs or MS Graph API
  if (
    (url.startsWith(process.env.BASEURL) ||
      url.startsWith('https://graph.microsoft.com')) &&
    !(headers as Record<string, unknown>)?.['x-api-key']
  ) {
    addHostHeaders(newHeaders, { access_token, id_token });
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

  console.log(`${config.method} ${url}`);
  // Fetch api response
  const response = await fetch(url, {
    signal: controller.signal,
    ...config,
  });
  clearTimeout(timer);

  return processResponse<T>(response);
};
