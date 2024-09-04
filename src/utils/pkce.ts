import { getRandomValues, subtle } from 'node:crypto';

const dec2hex = (dec: number) => {
  return `0${dec.toString(16)}`.substr(-2);
};

export const generateRandomString = () => {
  const array = new Uint32Array(56 / 2);
  getRandomValues(array);
  return Array.from(array, dec2hex).join('');
};

const sha256 = (plain: string) => {
  // returns promise ArrayBuffer
  const encoder = new TextEncoder();
  const data = encoder.encode(plain);
  return subtle.digest('SHA-256', data);
};

const base64urlencode = (a: ArrayBuffer) => {
  let str = '';
  const bytes = new Uint8Array(a);
  const len = bytes.byteLength;
  for (let i = 0; i < len; i++) {
    str += String.fromCharCode(bytes[i]);
  }
  return btoa(str).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
};

const challenge_from_verifier = async (v: string) => {
  const hashed = await sha256(v);
  const base64encoded = base64urlencode(hashed);
  return base64encoded;
};

export const pkceChallenge = async () => {
  const code_verifier = generateRandomString();
  const code_challenge = await challenge_from_verifier(code_verifier);

  return { code_challenge, code_verifier };
};
