const common = {
  format: [
    'html:reports/index.html',
    'json:reports/cucumber-report.json',
    'junit:reports/cucumber-report.xml',
    'progress-bar',
  ],
  formatOptions: { snippetInterface: 'async-await' },
  paths: ['tests/features/host/**/*.feature'],
  require: ['src/support/*.ts', 'src/steps/**/*.ts', 'src/hooks/**/*.ts'],
  requireModule: ['ts-node/register'],
};

const commonFeature = {
  format: ['progress'],
  formatOptions: { snippetInterface: 'async-await' },
  require: ['src/support/*.ts', 'src/steps/**/*.ts', 'src/hooks/**/*.ts'],
  requireModule: ['ts-node/register'],
};

// Host default profile
export default {
  ...common,
  worldParameters: {
    authClientId: '065ef1e3-2434-49df-bceb-d2329b1d79d2',
    authTenantId: '0159e9d0-09a0-4edf-96ba-a3deea363c28',
    authRedirectPath: '/login',
    namespace: 'host',
  },
};

// IXM default profile
export const ixm = {
  ...common,
  paths: ['tests/features/ixm/**/*.feature'],
  worldParameters: {
    authClientId: '1d75bae1-238e-4b55-bdc5-18b32e1c82ec',
    authTenantId: '0159e9d0-09a0-4edf-96ba-a3deea363c28',
    authRedirectPath: '/logincallback',
    namespace: 'ixm',
  },
};

// Profile to call feature from within feature
export const feature = { ...commonFeature };

// Profile for testing automation code
export const selfTest = {
  format: [
    'html:reports/index.html',
    'json:reports/cucumber-report.json',
    'junit:reports/cucumber-report.xml',
    'progress-bar',
  ],
  formatOptions: { snippetInterface: 'async-await' },
  paths: ['src/tests/**/*.feature'],
  require: ['src/support/*.ts', 'src/steps/**/*.ts', 'src/hooks/**/*.ts'],
  requireModule: ['ts-node/register'],
};
