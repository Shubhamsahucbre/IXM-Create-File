import { chromium } from 'playwright';
import { generateRandomString } from './pkce';
import { createServer } from 'node:http';

interface TokenResponse {
  expires_in: number;
  access_token: string;
  id_token: string;
}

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

  // Spin up a local server to listen to redirect url oauth2 flow call
  const server = createServer(async (_req, res) => {
    res.writeHead(200, {
      'Content-Type': 'text/html',
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
      'Access-Control-Allow-Headers': 'Content-Type',
    });

    // For implicit flow, tokens come in URL fragment, need JavaScript to extract them
    res.write(`
      <html>
      <head><title>Authentication Complete</title></head>
      <body>
        <h1>Processing authentication...</h1>
        <div id="status">Extracting tokens...</div>
        <script>
          try {
            // Extract tokens from URL fragment
            const fragment = window.location.hash.substring(1);
            const params = new URLSearchParams(fragment);
            
            const tokens = {
              access_token: params.get('access_token'),
              id_token: params.get('id_token'),
              token_type: params.get('token_type'),
              expires_in: params.get('expires_in'),
              state: params.get('state')
            };
            
            console.log('Extracted tokens:', tokens);
            document.getElementById('status').innerHTML = 
              'Tokens extracted: ' + (tokens.access_token ? 'SUCCESS' : 'NO ACCESS TOKEN');
            
            // Make the tokens available to the parent process
            window.authTokens = tokens;
            
          } catch (error) {
            console.error('Error extracting tokens:', error);
            document.getElementById('status').innerHTML = 'Error: ' + error.message;
          }
        </script>
      </body>
      </html>
    `);
    res.end();
  }).listen(0);

  const redirect_uri = `http://localhost:${(server.address() as any)?.port}${redirect_path}`;

  // Generate the oauth2 login uri with implicit flow for SPA
  const nonce = state; // Use same random value as nonce
  const login_uri = [
    `${authority}/oauth2/v2.0/authorize?`,
    `client_id=${encodeURIComponent(client_id)}`,
    `&redirect_uri=${encodeURIComponent(redirect_uri)}`,
    `&scope=${encodeURIComponent(scope)}`,
    '&response_type=token%20id_token', // Changed from 'code' to 'token id_token'
    '&response_mode=fragment', // Changed from 'query' to 'fragment'
    `&login_hint=${encodeURIComponent(username)}`,
    `&state=${state}`,
    `&nonce=${nonce}`, // Required for implicit flow
    // Removed PKCE parameters as they're not needed for implicit flow
    '&prompt=login', // Force login prompt
    '&domain_hint=', // Clear domain hint to avoid Windows auth
    '&wauth=http%3a%2f%2fschemas.microsoft.com%2fws%2f2008%2f06%2fidentity%2fauthenticationmethod%2fpassword', // Force password auth
  ].join('');

  // Launch an instance of Chrome (temporarily without incognito to debug)
  const browser = await chromium.launch({
    headless: false,
    args: [
      '--incognito', // Enable incognito mode for clean session
      '--disable-web-security',
      '--disable-features=VizDisplayCompositor',
      '--no-default-browser-check',
      '--disable-extensions',
      '--disable-plugins',
      '--disable-sync',
      '--disable-translate',
      '--disable-default-apps',
      '--no-first-run',
      '--disable-background-networking',
      '--disable-background-timer-throttling',
      '--disable-backgrounding-occluded-windows',
      '--disable-breakpad',
      '--disable-client-side-phishing-detection',
      '--disable-component-extensions-with-background-pages',
      '--disable-dev-shm-usage',
      '--disable-domain-reliability',
      '--disable-features=TranslateUI',
      '--disable-hang-monitor',
      '--disable-ipc-flooding-protection',
      '--disable-popup-blocking',
      '--disable-prompt-on-repost',
      '--disable-renderer-backgrounding',
      '--disable-sync',
      '--force-color-profile=srgb',
      '--metrics-recording-only',
      '--no-sandbox',
      '--password-store=basic',
      '--use-mock-keychain',
    ],
  });

  // Create a browser page WITHOUT HTTP credentials to avoid triggering Windows auth
  const context = await browser.newContext({
    ignoreHTTPSErrors: true,
    // Add headers that prevent Windows integrated authentication
    extraHTTPHeaders: {
      'User-Agent':
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
      Accept:
        'text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,*/*;q=0.8',
      'Accept-Language': 'en-US,en;q=0.5',
      'Accept-Encoding': 'gzip, deflate, br',
      'Cache-Control': 'no-cache',
      Pragma: 'no-cache',
      // Explicitly disable Windows authentication
      'X-Requested-With': 'XMLHttpRequest',
    },
    recordVideo: {
      dir: `${__dirname}/.videos/`,
    },
  });
  context.setDefaultTimeout(timeout);
  const page = await context.newPage();

  // Intercept requests to block Windows Integrated Authentication
  await page.route('**/*', async (route) => {
    const url = route.request().url();

    // Block Windows Integrated Authentication (WIA) requests
    if (url.includes('/adfs/ls/wia') || url.includes('wauth=integrated')) {
      console.log('🚫 Blocking Windows Integrated Auth request:', url);

      // Redirect to form-based authentication instead
      const formAuthUrl = url
        .replace('/adfs/ls/wia', '/adfs/ls/')
        .replace(
          'wauth=integrated',
          'wauth=http%3a%2f%2fschemas.microsoft.com%2fws%2f2008%2f06%2fidentity%2fauthenticationmethod%2fpassword',
        );

      console.log('🔄 Redirecting to form auth:', formAuthUrl);
      await route.fulfill({
        status: 302,
        headers: {
          Location: formAuthUrl,
        },
      });
      return;
    }

    // Continue with other requests normally
    await route.continue();
  });

  try {
    // Navigate to the login screen
    console.log('🔗 Navigating to login URI:', login_uri);
    await page.goto(login_uri);

    // Wait for any redirects to complete and check final page
    console.log('⏳ Waiting for page to load...');
    try {
      await page.waitForLoadState('networkidle', { timeout: 30000 });
    } catch (error) {
      console.log('⚠️ Network idle timeout, but continuing...');
    }
    await page.waitForTimeout(2000);
    console.log('✅ Final page URL:', page.url());

    // Check if we're on CBRE ADFS page (direct form) or Microsoft page (Continue button)
    if (page.url().includes('sso.cbre.com/adfs/ls/')) {
      console.log(
        'Detected CBRE ADFS form page, filling credentials directly...',
      );

      // Fill ADFS form directly
      try {
        const usernameField = page
          .locator('input[type="email"]#userNameInput')
          .first();
        const passwordField = page
          .locator('#passwordInput, input[type="password"]')
          .first();

        // Check if username field needs filling
        const currentUsername = await usernameField
          .inputValue()
          .catch(() => '');
        if (!currentUsername || currentUsername.length === 0) {
          console.log('Filling username field...');
          await usernameField.fill(username);
        } else {
          console.log('Username already filled:', currentUsername);
        }

        // Fill password field
        console.log('Filling password field...');
        await passwordField.fill(password);

        // Click sign in button
        const signInButton = page
          .locator('#submitButton, input[type="submit"], button[type="submit"]')
          .first();
        console.log('Clicking Sign In button...');
        await signInButton.click();

        // Wait and check what happens after sign in
        await page.waitForTimeout(3000);
        console.log('Page URL after sign in:', page.url());
      } catch (e) {
        console.error('Error filling ADFS form:', e);
      }
    } else {
      console.log(
        'Detected Microsoft login page, looking for Continue button...',
      );

      // Original Microsoft login flow
      try {
        await page
          .getByRole('button', {
            name: 'Continue',
          })
          .waitFor({
            state: 'visible',
            timeout: 10000,
          });
        await page
          .getByRole('button', {
            name: 'Continue',
          })
          .click();
      } catch (e) {
        console.error('Continue button not found:', e);
      }
    }

    // Handle Azure AD prompts automatically
    // Wait a moment for potential redirects
    await page.waitForTimeout(3000);

    // Handle "Stay signed in?" prompt
    try {
      const staySignedInButton = page.locator(
        'input[type="submit"][value*="Yes"], button:has-text("Yes")',
      );
      if (await staySignedInButton.isVisible({ timeout: 5000 })) {
        console.log('Handling "Stay signed in?" prompt...');
        await staySignedInButton.click();
        await page.waitForTimeout(2000);
      }
    } catch (e) {
      // No "Stay signed in" prompt - continue
    }

    // Handle app consent/trust prompts
    try {
      const consentButton = page.locator(
        'input[type="submit"][value*="Accept"], button:has-text("Accept"), input[value*="Continue"], button:has-text("Continue")',
      );
      if (await consentButton.isVisible({ timeout: 5000 })) {
        console.log('Handling app consent prompt...');
        await consentButton.click();
        await page.waitForTimeout(3000);
        console.log('Page URL after consent:', page.url());
      }
    } catch (e) {
      // No consent prompt - continue
    }

    // Final URL check before waiting for callback
    console.log('Final page URL before callback wait:', page.url());

    // If we're at appverify, try to extract any codes or continue the flow
    console.log(
      'Checking if URL contains appverify:',
      page.url().includes('appverify'),
    );
    if (page.url().includes('appverify')) {
      console.log(
        'At appverify page, checking for authorization code or tokens...',
      );

      // First, check if there are tokens already available on the page
      try {
        const tokens = await page.evaluate(() => {
          // Check for tokens in various places
          const body = document.body.innerText;

          // Look for access_token or authorization code patterns
          const accessTokenMatch = body.match(
            /access_token[=:]\s*['"']?([^'"\s&]+)/i,
          );
          const idTokenMatch = body.match(/id_token[=:]\s*['"']?([^'"\s&]+)/i);
          const codeMatch = body.match(/code[=:]\s*['"']?([^'"\s&]+)/i);

          return {
            access_token: accessTokenMatch ? accessTokenMatch[1] : null,
            id_token: idTokenMatch ? idTokenMatch[1] : null,
            code: codeMatch ? codeMatch[1] : null,
            pageContent: body.substring(0, 500), // First 500 chars for debugging
          };
        });

        console.log('Tokens found on appverify page:', {
          access_token: tokens.access_token ? 'YES' : 'NO',
          id_token: tokens.id_token ? 'YES' : 'NO',
          code: tokens.code ? 'YES' : 'NO',
        });
        console.log('Page content preview:', tokens.pageContent);

        if (tokens.access_token || tokens.id_token) {
          console.log('Found tokens directly on page, returning them...');
          server.close();
          browser.close();
          return {
            access_token: tokens.access_token || '',
            id_token: tokens.id_token || '',
            expires_in: 3600, // Default 1 hour
          };
        }
      } catch (e) {
        console.log('Error extracting tokens from page:', e);
      }

      // If no tokens found, try to trigger redirect or form submission
      console.log(
        'No direct tokens/code found, checking for forms or redirects...',
      );

      // Wait for potential automatic redirect
      try {
        await page.waitForNavigation({ timeout: 5000 });
        console.log('Appverify redirected to:', page.url());
      } catch (e) {
        console.log('No automatic redirect, checking for forms...');

        // Try to find and submit any forms
        const forms = await page.locator('form').count();
        console.log('Found forms on appverify page:', forms);

        if (forms > 0) {
          console.log('Attempting to submit first form...');
          await page
            .locator('form')
            .first()
            .evaluate((form) => (form as HTMLFormElement).submit());

          try {
            await page.waitForNavigation({ timeout: 10000 });
            console.log('Form submission redirected to:', page.url());
          } catch (formError) {
            console.log('No redirect after form submission');
          }
        }
      }
    }

    // For implicit flow, wait for redirect to callback URL with tokens in fragment
    console.log('⏳ Waiting for redirect to callback URL with tokens...');
    await page.waitForURL(
      new RegExp(redirect_uri.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')),
      { timeout },
    );

    // Extract tokens from URL fragment
    console.log('✅ Callback URL reached:', page.url());
    const tokens = await page.evaluate(() => {
      // Check if we have window.authTokens set by our callback page JavaScript
      if ((window as any).authTokens) {
        return (window as any).authTokens;
      }

      // Fallback: extract from URL fragment
      const fragment = window.location.hash.substring(1);
      const params = new URLSearchParams(fragment);

      return {
        access_token: params.get('access_token'),
        id_token: params.get('id_token'),
        token_type: params.get('token_type'),
        expires_in: params.get('expires_in'),
        state: params.get('state'),
      };
    });

    console.log('🔍 Extracted tokens:', {
      access_token: tokens.access_token ? 'Present' : 'Missing',
      id_token: tokens.id_token ? 'Present' : 'Missing',
      token_type: tokens.token_type,
      expires_in: tokens.expires_in,
    });

    if (!tokens.access_token || !tokens.id_token) {
      throw new Error(
        `Missing required tokens. Access token: ${tokens.access_token ? 'Present' : 'Missing'}, ID token: ${tokens.id_token ? 'Present' : 'Missing'}`,
      );
    }

    server.close();
    browser.close();

    return {
      access_token: tokens.access_token,
      id_token: tokens.id_token,
      expires_in: tokens.expires_in
        ? Number.parseInt(tokens.expires_in, 10)
        : 3600,
    };
  } catch (e) {
    await page.screenshot({
      path: `${__dirname}/.screenshots/screenshot_${Date.now()}.png`,
    });
    //make sure videos are saved
    context.close();
    throw e;
  }
};
