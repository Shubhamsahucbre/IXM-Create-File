/**
 * Manage Azure AD authentication for test user without MFA
 *
 * @author yann.combarnous@cbre.com
 */
import { acquireTokenWithUsernamePassword } from './playwright';
import * as dotenv from 'dotenv';

dotenv.config();

// Debug: Check if .env file is loaded
console.log('🔧 ENV DEBUG: Current working directory:', process.cwd());
console.log('🔧 ENV DEBUG: Node environment:', process.env.NODE_ENV);
console.log(
  '🔧 ENV DEBUG: All Azure-related env vars:',
  Object.keys(process.env)
    .filter((key) => key.startsWith('AZURE'))
    .map(
      (key) =>
        `${key}=${process.env[key] ? `"${process.env[key]}"` : 'undefined'}`,
    ),
);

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

  console.log('🔍 DEBUG: Checking environment variables...');
  console.log('🔍 DEBUG: AZURE_USERNAME exists:', !!process.env.AZURE_USERNAME);
  console.log('🔍 DEBUG: AZURE_PASSWORD exists:', !!process.env.AZURE_PASSWORD);
  console.log(
    '🔍 DEBUG: AZURE_USERNAME value:',
    process.env.AZURE_USERNAME
      ? `"${process.env.AZURE_USERNAME}"`
      : 'undefined',
  );
  console.log(
    '🔍 DEBUG: AZURE_PASSWORD value:',
    process.env.AZURE_PASSWORD
      ? `"${process.env.AZURE_PASSWORD.substring(0, 3)}***"`
      : 'undefined',
  );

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

  console.log('🔍 DEBUG: Calling Playwright with credentials...');
  console.log('🔍 DEBUG: Username being passed:', `"${AZURE_USERNAME}"`);
  console.log(
    '🔍 DEBUG: Password being passed:',
    `"${AZURE_PASSWORD.substring(0, 3)}***"`,
  );

  const authResponse = await acquireTokenWithUsernamePassword({
    client_id,
    tenant_id,
    username: AZURE_USERNAME,
    password: AZURE_PASSWORD,
    redirect_path,
  });

  console.log('🔍 DEBUG: Auth response received:', {
    expires_in: authResponse.expires_in,
    expires_in_type: typeof authResponse.expires_in,
    access_token_present: !!authResponse.access_token,
    id_token_present: !!authResponse.id_token,
  });

  // Handle expires_in safely
  const expiresIn = authResponse.expires_in || 3600; // Default to 1 hour if undefined
  const expiresInNumber =
    typeof expiresIn === 'string' ? Number.parseInt(expiresIn, 10) : expiresIn;

  const newTokenStore = {
    access_token: authResponse.access_token,
    expires_on: new Date(Date.now() + expiresInNumber * 1000).toISOString(),
    id_token: authResponse.id_token,
  };
  setTokenStore(newTokenStore);

  return newTokenStore;
};
