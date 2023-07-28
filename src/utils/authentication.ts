/**
 * Manage Azure AD authentication for test user without MFA
 *
 * @author yann.combarnous@cbre.com
 */
import { AuthenticationContext, TokenResponse } from 'adal-node';
import * as dotenv from 'dotenv';

dotenv.config();

const CLIENTID = 'abce679a-06c1-4ec7-8f11-3f396d860fc2';
const AUTHORITY = `https://login.microsoftonline.com/cbre.onmicrosoft.com/`;
const RESOURCE = 'https://graph.microsoft.com';

/**
 * Persistent store for tokens
 */
const getTokenStore = () => {
  try {
    const tokens = JSON.parse(process.env.AUTH_TOKENS ?? '') as TokenResponse;
    return tokens;
  } catch (e) {
    return {
      accessToken: '',
      expiresOn: '2001-01-01T00:00:00.000Z',
      refreshToken: '',
    } as TokenResponse;
  }
};

const setTokenStore = (tokens: TokenResponse) => {
  process.env.AUTH_TOKENS = JSON.stringify(tokens);
  return tokens;
};

const authenticationContext = new AuthenticationContext(AUTHORITY, true);

/**
 * Retrieve access token
 * @returns access token
 */
export const getToken = () =>
  new Promise((resolve, reject) => {
    const now = new Date();
    now.setMinutes(now.getMinutes() + 2);

    if (!process.env.AZURE_USERNAME || !process.env.AZURE_PASSWORD) {
      reject('Missing env variables AZURE_USERNAME or AZURE_PASSWORD');
    }
    const { AZURE_USERNAME = '', AZURE_PASSWORD = '' } = process.env;
    let tokenStore = getTokenStore();

    // Token still valid for 2mn
    if (
      tokenStore.accessToken &&
      tokenStore.accessToken.length > 0 &&
      new Date(tokenStore.expiresOn) > now
    ) {
      return resolve(tokenStore.accessToken);
    }
    if (tokenStore.refreshToken && tokenStore.refreshToken.length > 0) {
      return authenticationContext.acquireTokenWithRefreshToken(
        tokenStore.refreshToken,
        CLIENTID,
        RESOURCE,
        (error, res) => {
          if (error) return reject('Could not refresh access token');
          const { accessToken, expiresOn } = res as TokenResponse;
          tokenStore = setTokenStore({ ...tokenStore, accessToken, expiresOn });
          return resolve(tokenStore.accessToken);
        },
      );
    } else {
      return authenticationContext.acquireTokenWithUsernamePassword(
        RESOURCE, //00000003-0000-0000-c000-000000000000',
        AZURE_USERNAME,
        AZURE_PASSWORD,
        CLIENTID,
        (error, res) => {
          if (!res || error) return reject(error);
          tokenStore = setTokenStore(res as TokenResponse);
          return resolve(tokenStore.accessToken);
        },
      );
    }
  });
