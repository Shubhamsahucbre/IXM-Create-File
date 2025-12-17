# Copilot Instructions for Host API Automation Framework

## Project Overview

This is a **dual-service BDD testing framework** for CBRE Host and IXM APIs using CucumberJS with **Karate-inspired syntax**. Tests run against real Azure AD-authenticated endpoints without requiring programming knowledge for test authors.

### Architecture: Two Testing Namespaces

- **Host APIs**: Real estate management platform (`/host/**` features)
- **IXM APIs**: Identity and location services (`/ixm/**` features)

Each namespace has separate authentication configs in `cucumber.mjs`:
```javascript
// Host: authClientId: '065ef1e3-2434-49df-bceb-d2329b1d79d2'
// IXM:  authClientId: '1d75bae1-238e-4b55-bdc5-18b32e1c82ec'
```

## Key Development Patterns

### 1. Karate-Style Gherkin Steps
Tests use custom DSL resembling Karate framework:
```gherkin
Given url '/space/searchProperties'
Given request {"propertyKey": "mapSpaceCrossRefId", "propertyValues": ["2100ROSS-17TH-AMBER"]}
When method post
Then status 200
And response.mapSpaceCrossRefId == request.mapSpaceCrossRefId
```

### 2. Dynamic Value Injection with Keywords
Use `\#(keyword)\#` syntax for dynamic values:
```gherkin
Given url '/booking/userschedule/?startTime=\#(date.addMinutes(-15))\#&endTime=\#(date.addHours(2))\#'
Given request.name = random("TEST-COMMON")
```

Built-in keywords in `src/utils/customWorld.ts`:
- `date.now()`, `date.addHours(1)`, `date.addMinutes(15)`
- `random("prefix")` for unique test data

### 3. Fixture System
JSON fixtures in `tests/fixtures/` are auto-discovered as Cucumber parameter types:
```gherkin
Given request createBuilding.json  # References tests/fixtures/building/createBuilding.json
```

### 4. Response Validation Patterns
```gherkin
Then match response.id == "\#uuid"
And match response == 
  | startTime | request.startTime |
  | endTime   | request.endTime   |
```

## Critical Development Workflows

### Running Tests
```bash
# Host API tests by tags
npm run testHost "@regression or @space"
npm run testDebugHost "@toDebug"

# IXM API tests  
npm run testIxm "@ixm"
npm run testDebugIxm "@toDebug"
```

### Authentication Setup
Requires `.env` file with:
```bash
BASEURL=https://api-dev.cbrehost.com
AZURE_USERNAME=test.user@cbre.com
AZURE_PASSWORD='password'
```

Authentication is automatic via Playwright (`src/utils/playwright.ts`) using Azure AD without MFA.

### Test Structure Requirements

**Feature Organization:**
- Host tests: `tests/features/host/**/*.feature`
- IXM tests: `tests/features/ixm/**/*.feature` 
- Fixtures: `tests/fixtures/**/*.json`

**Step Definitions:** All in `src/steps/karate.steps.ts` (1200+ lines) - this is the core API interaction logic.

## Integration Points

### Custom World State Management
`src/utils/customWorld.ts` maintains test state:
- HTTP request/response objects
- Authentication tokens (auto-refreshed)
- Dynamic variable storage via `memory` Map
- Date utilities for time-based testing

### API Client Architecture
`src/utils/apiClient.ts` handles:
- Token injection into headers (`Authorization` + `x-id-token`)
- Response processing with automatic JSON parsing
- Error handling and timeout management (60s default)

## Development Guidelines

### Adding New Tests
1. Create `.feature` file in appropriate namespace directory
2. Use existing step patterns from `karate.steps.ts`
3. Add JSON fixtures to `tests/fixtures/` if needed
4. Tag scenarios appropriately (`@regression`, `@azure`, `@space`)

### Custom Step Definitions
Extend `src/steps/karate.steps.ts` using Cucumber decorators:
```typescript
Given('custom step {string}', async function(this: TestDataMemory, param: string) {
  // Use this.save(key, value) for state management
  // Use query() from apiClient for HTTP calls
});
```

### Fixture Management
- Files auto-discovered from `tests/fixtures/**/*.json`
- Supports nested folders but filenames must be unique
- Use `defineParameterType` in `src/support/parameter_types.ts` for new file types

### Environment Configuration
- Base URLs and auth configured per namespace in `cucumber.mjs`
- Sensitive data in `.env` (copy from `.env.example`)
- Biome formatting enforced via `lint-staged`

## Performance Testing
JMeter tests available in `tests/performance-test/iXM-Web-Perf-Test.jmx` for load testing scenarios.

## CI/CD Notes
- Reports generated in `reports/` (HTML, JSON, JUnit XML)
- Uses GitHub Pages for test result publishing
- TypeScript compilation checked via `npm run verify`