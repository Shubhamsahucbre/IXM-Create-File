/* eslint-disable */
const dotenv = require('dotenv');
dotenv.config();
const { google } = require('googleapis');
const googleKey = {
  type: 'service_account',
  project_id: 'cbre360-26df9',
  private_key_id: 'b32da131d051cfeeedea20b52aa909029ce5d1cc',
  private_key: process.env.GOOGLE_PRIVATE_KEY,
  client_email: 'host-test@cbre360-26df9.iam.gserviceaccount.com',
  client_id: '117976125547891224155',
  auth_uri: 'https://accounts.google.com/o/oauth2/auth',
  token_uri: 'https://oauth2.googleapis.com/token',
  auth_provider_x509_cert_url: 'https://www.googleapis.com/oauth2/v1/certs',
  client_x509_cert_url:
    'https://www.googleapis.com/robot/v1/metadata/x509/host-test%40cbre360-26df9.iam.gserviceaccount.com',
  universe_domain: 'googleapis.com',
};

const auth = new google.auth.JWT({
  email: googleKey.client_email,
  key: googleKey.private_key,
  scopes: [
    'openid',
    'https://www.googleapis.com/auth/userinfo.email',
    'https://www.googleapis.com/auth/userinfo.profile',
    'https://www.googleapis.com/auth/calendar',
    'https://www.googleapis.com/auth/admin.directory.user',
    'https://www.googleapis.com/auth/contacts.readonly',
  ],
  subject: process.env.GOOGLE_USERNAME,
});

// Fetches access token on behalf of impersonated user
auth.authorize(function (error, tokens) {
  console.log(tokens);
  if (error) {
    console.log(error);
  } else {
    console.log('Successfully connected!');
  }
});

// Fetches id token of the service account
const auth2 = new google.auth.JWT({
  email: googleKey.client_email,
  key: googleKey.private_key,
  //subject: SUBJECT,
});

auth2
  .fetchIdToken(
    '202285861662-7n4cn78qsjji12m296m4b1t38m0b36pt.apps.googleusercontent.com',
  )
  .then((idToken) => console.log({ idToken }));
