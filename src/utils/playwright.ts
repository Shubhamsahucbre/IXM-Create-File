import { chromium } from 'playwright';
import { pkceChallenge, generateRandomString } from './pkce';
import { createServer } from 'node:http';

interface TokenResponse {
  expires_in: number;
  access_token: string;
  id_token: string;
}

// Function to wait for promise with timeout
const waitForPromise = <T>(promise: Promise<T>, timeout: number, msg: string) =>
  new Promise<T>((resolve, reject) => {
    const timer = setTimeout(() => {
      reject(new Error(msg));
    }, timeout);
    promise.then((value) => {
      clearTimeout(timer);
      resolve(value);
    }, reject);
  });

const timeout = 30_000;
const scope = 'openid profile email';

export const acquireTokenWithUsernamePassword = async ({
  client_id,
  tenant_id,
  username,
  password,
  redirect_path,
}: {
  client_id: string;
  tenant_id: string;
  username: string;
  password: string;
  redirect_path: string;
}): Promise<TokenResponse> => {
  console.log('Fetching tokens with Playwright');
  console.log('Password provided for authentication');

  // Get client app related related settings
  const authority = `https://login.microsoftonline.com/${tenant_id}`;
  const state = generateRandomString();
  let code = '';

  const { code_challenge, code_verifier } = await pkceChallenge();

  let resolveCode: (value: string) => void;
  const promiseAuthCode = new Promise<string>((resolve) => {
    resolveCode = resolve;
  });

  // Spin up a local server to listen to redirect url oauth2 flow call
  const server = createServer(async (req, res) => {
    res.writeHead(200, { 'Content-Type': 'text/plain' });
    const searchParams = new URL(`http://localhost${req.url}`).searchParams;
    const response_code = searchParams.get('code');
    const response_state = searchParams.get('state');

    if (response_state !== state) {
      res.write('Invalid state');
      res.end();
      return;
    }

    if (response_code) {
      resolveCode(response_code);
      res.write('Code received');
      res.end();
      return;
    }

    res.write('No code received');
    res.end();
  }).listen(0);

  const redirect_uri = `http://localhost:${(server.address() as any)?.port}${redirect_path}`;

  // Generate the oauth2 login uri
  const login_uri = [
    `${authority}/oauth2/v2.0/authorize?`,
    `client_id=${encodeURIComponent(client_id)}`,
    `&redirect_uri=${encodeURIComponent(redirect_uri)}`,
    `&scope=${encodeURIComponent(scope)}`,
    '&response_type=code',
    '&response_mode=query',
    `&login_hint=${encodeURIComponent(username)}`,
    `&state=${state}`,
    `&code_challenge=${code_challenge}`,
    '&code_challenge_method=S256',
  ].join('');

  // Launch an instance of Chrome
  const browser = await chromium.launch({ headless: true });

  // Create a browser page, including basic authentication
  const context = await browser.newContext({
    httpCredentials: {
      username,
      password,
      origin: 'https://sso.cbre.com',
    },
    ignoreHTTPSErrors: true,
    recordVideo: {
      dir: `${__dirname}/.videos/`,
    },
  });
  context.setDefaultTimeout(timeout);
  const page = await context.newPage();

  try {
    // Navigate to the login screen
    await page.goto(login_uri);

    // Confirm login
    try {
      await page
        .getByRole('button', {
          name: 'Continue',
        })
        .waitFor({
          state: 'visible',
          timeout: 20000,
        });
      await page
        .getByRole('button', {
          name: 'Continue',
        })
        .click();
    } catch (e) {
      console.error(e);
    }

    // Spin up a new page to handle the token request
    code = await waitForPromise<string>(
      promiseAuthCode,
      timeout,
      'Timeout waiting for code',
    );
  } catch (e) {
    await page.screenshot({
      path: `${__dirname}/.screenshots/screenshot_${Date.now()}.png`,
    });
    //make sure videos are saved
    context.close();
    throw e;
  }

  // compose the token request body
  const body = new URLSearchParams({
    client_id,
    scope,
    code,
    redirect_uri,
    grant_type: 'authorization_code',
    code_verifier,
  }).toString();

  const page2 = await browser.newPage();
  page2.setDefaultTimeout(timeout);
  await page2.goto(redirect_uri);

  // Token request needs to be cross-origin, so from the browser context
  const response = await page2.evaluate(
    async ({ body, tenant_id }) => {
      document.write('Fetching tokens');
      const res = await fetch(
        `https://login.microsoftonline.com/${tenant_id}/oauth2/v2.0/token`,
        {
          method: 'POST',
          headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
          },
          body,
        },
      ).then((r) => r.json());
      return res;
    },
    { body, tenant_id },
  );

  server.close();
  browser.close();

  return response;
};
