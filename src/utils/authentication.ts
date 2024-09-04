/**
 * Manage Azure AD authentication for test user without MFA
 *
 * @author yann.combarnous@cbre.com
 */
import { acquireTokenWithUsernamePassword } from './playwright';
import * as dotenv from 'dotenv';

dotenv.config();

interface TokenStore {
  expires_on: string;
  access_token: string;
  id_token: string;
}

/**
 * Persistent store for tokens
 */
const getTokenStore = () => {
  try {
    const tokenStore = JSON.parse(process.env.AUTH_TOKENS ?? '') as TokenStore;
    return tokenStore;
  } catch (e) {
    return undefined;
  }
};

const setTokenStore = (tokenStore: TokenStore) => {
  process.env.AUTH_TOKENS = JSON.stringify(tokenStore);
  return tokenStore;
};

/**
 * Retrieve access token
 * @returns access token
 */
export const getToken = async (
  client_id: string,
  tenant_id: string,
  redirect_path: string,
) => {
  const now = new Date();
  now.setMinutes(now.getMinutes() + 2);

  if (!process.env.AZURE_USERNAME || !process.env.AZURE_PASSWORD) {
    throw new Error('Missing env variables AZURE_USERNAME or AZURE_PASSWORD');
  }
  const { AZURE_USERNAME = '', AZURE_PASSWORD = '' } = process.env;
  const tokenStore = getTokenStore();

  // Token still valid for 2mn
  if (
    tokenStore?.access_token &&
    tokenStore.access_token.length > 0 &&
    new Date(tokenStore.expires_on) > now
  ) {
    return tokenStore;
  }

  const authResponse = await acquireTokenWithUsernamePassword({
    client_id,
    tenant_id,
    username: AZURE_USERNAME,
    password: AZURE_PASSWORD,
    redirect_path,
  });

  const newTokenStore = {
    access_token: authResponse.access_token,
    expires_on: new Date(
      Date.now() + authResponse.expires_in * 1000,
    ).toISOString(),
    id_token: authResponse.id_token,
  };
  setTokenStore(newTokenStore);

  return newTokenStore;
};
