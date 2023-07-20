/* eslint-disable */
const { google } = require('googleapis');
const googleKey = {
  type: 'service_account',
  project_id: 'cbre360-26df9',
  private_key_id: '9020123c316fba8ad31e2bbfcf766f8f4c61688d',
  private_key:
    '-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDDAlZ3xeVNdPab\nddkylb3edWKzgInJ4HYU9d+K/OQ9zEno3b73a9crJ3q20xV157YRd4WJ6NitU7Ub\nPCcrid2MPrIZXLL2TXjukiKap/+AuOddYCwnQrvQSZmHCxYb8OsKxaF3lrhmeOXZ\nnaSALobH3TlSrxuNForiyYXarBinKoGwrnRgSN3tMC3lPBgZ6ThWCpuODZDJUSrY\nEuihiz+Ijc+3mDCYSzRco5NFrA0HvkXLGaiBoi48cD5YRQ+iUv+ezNO0wb8A6+eJ\nyzgW0ZKERBFNhKTSc1rkL62Xzm4f1CwnwNSNBZkvlAi8oOwRP2YG8WA+CMy19W0O\nUcmziRAvAgMBAAECggEAMO+fP0M7/aoCUJTMQnNtSCvw7tasvSpEt5HT3Q8FP7TK\nP1OWHoTDZCLuGn7x/bp95/g0XJ0/8o70/bakpbpdDFqXWuH2TvS2CjhF0sWhym2c\nMcR2kAuhEe3GRyszCyPz96oMkPQTpjNkiq2SoFAMpo8PWX5zzX4AsFSd8HgLX7dM\n3IvLKKdNm6AEERWSawjW6YuCe6YTslScym+tj6igBW1VKkARLKMuf7yskk5i4oud\nGqMbQ6Ip0URejZKDntXFTket5jCP+CoxbSXeijQZFIqHoykrWHzTqHjs7N6C3uGs\nYD+ndaBaQZlQeyCkjcH5JSYIjyVA+hyAELEDNQoDkQKBgQDf8YxURSJalv+RvQl0\nCKFrNIptHD7ozvXKPsMizSR6N2YCQ02SgGmOVpL4bNEXwN3a9mNzavdMeDbzZhbA\nyYE8RVvw2U5ILpzPjqizB3rdQ4U69WVhoRVAR16SF8wdfqR3NPUW0+1ptOyHfr8e\nEQWKkRmxBzWHAUJtB1XKCxo8CwKBgQDe7HuSommhRXpN/4N/ug9EHLMk9lwBqdgj\nQIvjmjZldc7hOs1ht42K9JzRx7e6o/RBBDdYYYSo/YEOJVCA8uLyI+jN+DXB9ptH\nz2+rkb3UODCvVyT7oBIrlyw9n8XMS9A8Z+IxJCk3cyCDsb0S2+rsUQai5gpH7RZ2\n9v8s/FCu7QKBgQDWkTCceZUd6Tm8ILzTAYXwGupa+spH9CxKeHItgRLnSvchSe0k\nZoc8yzSMdG6u7KtlJdhJ+P4ztaco9PLuCuQZpHcgQIWh4Y97yztWNd+B6zTXNdLK\nhTXAXeF95vE6fWIFmacPFUWPl7tdY5KoszR0/Ov502d1ED7eCj4nlRWw2wKBgBT6\n/MZYMsjS2SfuHFoxEK7AZLvd09r0OTtYH9JT+TqjU80u05WWyOODEh9MRKZ0N9DG\nrM7Mnseo1DSYnnMEaQeRCaAY9DZFF2gyxbfIB62pfCuEcB6eehdQKwHBv8Pyfq6w\nuEEXvilR1IWQfNMBj6KeHZnHPMB4N90Kcgmx1YYhAoGAFDJS5HZKCK3W6KsjD3tX\nh0FGqMQM9OiKV3yIXriF237pykstEWlPX1lZUcXJzKx+hKwNGhVu8A7hJciiEmz0\nO1bWIlSKikjr9TfwEIHpUV732i6drc/y0nVVuvUevqvfU4Uy5WK2fyXd2VAekU+k\nzgeVby4iUo/nvFa+UoC681c=\n-----END PRIVATE KEY-----\n',
  client_email: 'host-test@cbre360-26df9.iam.gserviceaccount.com',
  client_id: '117976125547891224155',
  auth_uri: 'https://accounts.google.com/o/oauth2/auth',
  token_uri: 'https://oauth2.googleapis.com/token',
  auth_provider_x509_cert_url: 'https://www.googleapis.com/oauth2/v1/certs',
  client_x509_cert_url:
    'https://www.googleapis.com/robot/v1/metadata/x509/host-test%40cbre360-26df9.iam.gserviceaccount.com',
  universe_domain: 'googleapis.com',
};

const SUBJECT = 'host.test@cbrehost.com';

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
  subject: SUBJECT,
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
  .then(console.log);
