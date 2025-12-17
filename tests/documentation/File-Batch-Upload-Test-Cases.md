# IXM File Batch Upload API - Test Cases Documentation

## API Specification

| Property | Value |
|----------|-------|
| **Endpoint** | `/ixm/file/batch` |
| **Method** | `POST` |
| **Content-Type** | `multipart/form-data` |
| **Authentication** | Required (Azure AD OAuth2) |
| **Headers** | `Authorization`, `x-id-token` |

## Request Format

### Multipart Form Data Structure
```
Content-Type: multipart/form-data; boundary=----WebKitFormBoundary

------WebKitFormBoundary
Content-Disposition: form-data; name="metadata"

[JSON Array of file metadata objects]
------WebKitFormBoundary
Content-Disposition: form-data; name="files"; filename="file1.pdf"
Content-Type: application/pdf

[Binary file data 1]
------WebKitFormBoundary
Content-Disposition: form-data; name="files"; filename="file2.json"
Content-Type: application/json

[Binary file data 2]
------WebKitFormBoundary--
```

### Metadata JSON Schema
```json
[
  {
    "fileType": "OCCUPANCY | FOREIGN_REFERENCES",
    "name": "string (required)",
    "url": "string (required)",
    "buildingId": "string (required)",
    "data": ["array of strings (optional)"],
    "customProperties": {
      "key": "value (optional)"
    }
  }
]
```

---

## Test Case Summary

| Test ID | Category | Scenario | Priority | Status |
|---------|----------|----------|----------|--------|
| TC-01 | Functional | Batch upload multiple OCCUPANCY files | High | ✅ Ready |
| TC-02 | Functional | Batch upload multiple FOREIGN_REFERENCES files | High | ✅ Ready |
| TC-03 | Functional | Batch upload mixed file types | High | ✅ Ready |
| TC-04 | Functional | Batch upload with minimal metadata | Medium | ✅ Ready |
| TC-05 | Functional | Batch upload single file | Medium | ✅ Ready |
| TC-06 | Error | Empty metadata array | High | ✅ Ready |
| TC-07 | Error | Missing metadata field | High | ✅ Ready |
| TC-08 | Error | Missing fileType | High | ✅ Ready |
| TC-09 | Error | Missing name | High | ✅ Ready |
| TC-10 | Error | Missing buildingId | High | ✅ Ready |
| TC-11 | Error | Missing url | High | ✅ Ready |
| TC-12 | Error | Invalid fileType value | High | ✅ Ready |
| TC-13 | Error | Invalid buildingId format | Medium | ✅ Ready |
| TC-14 | Error | Malformed JSON | Medium | ✅ Ready |
| TC-15 | Error | Unauthorized access | High | ✅ Ready |

**Total Test Cases:** 15  
**Functional:** 5 | **Error:** 10

---

## Detailed Test Cases

### TC-01: Batch Upload Multiple OCCUPANCY Files

| Field | Details |
|-------|---------|
| **Test ID** | TC-01 |
| **Test Name** | Batch upload multiple OCCUPANCY files successfully |
| **Objective** | Verify batch upload of 2 OCCUPANCY files with complete metadata |
| **Prerequisites** | Valid authentication tokens, Building ID exists |
| **Test Data** | 2 OCCUPANCY files with customProperties |

**Test Steps:**

| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set Authorization and x-id-token headers | Headers set successfully |
| 2 | Prepare metadata array with 2 OCCUPANCY files | Metadata formatted correctly |
| 3 | Send POST request to /ixm/file/batch | Request sent |
| 4 | Verify response status code | Status = 200 OK |
| 5 | Verify response is an array | Response type = array |
| 6 | Verify first file has valid ID | response[0].id exists |
| 7 | Verify first file type | response[0].fileType = "OCCUPANCY" |
| 8 | Verify first file name | response[0].name = "Batch Occupancy File 1" |
| 9 | Verify first file buildingId | response[0].buildingId = "LUS140664" |
| 10 | Verify first file audit info | createdBy, createdTs exist |
| 11 | Verify second file has valid ID | response[1].id exists |
| 12 | Verify second file metadata | All fields match request |

**Validation Points:**
- ✅ Status Code: 200
- ✅ Response Type: Array
- ✅ Array Length: 2
- ✅ Each file has unique ID
- ✅ File types match request
- ✅ Custom properties preserved
- ✅ Audit trail created
- ⏱️ Response time < 3000ms

**Sample Request:**
```json
{
  "metadata": [
    {
      "fileType": "OCCUPANCY",
      "name": "Batch Occupancy File 1",
      "url": "https://example.com/batch-file-1.pdf",
      "buildingId": "LUS140664",
      "data": ["occupancy-batch-1"],
      "customProperties": {
        "category": "occupancy",
        "batch": "1"
      }
    },
    {
      "fileType": "OCCUPANCY",
      "name": "Batch Occupancy File 2",
      "url": "https://example.com/batch-file-2.pdf",
      "buildingId": "LUS140664",
      "data": ["occupancy-batch-2"],
      "customProperties": {
        "category": "occupancy",
        "batch": "2"
      }
    }
  ]
}
```

**Expected Response:**
```json
[
  {
    "id": "unique-id-1",
    "fileType": "OCCUPANCY",
    "name": "Batch Occupancy File 1",
    "url": "https://example.com/batch-file-1.pdf",
    "buildingId": "LUS140664",
    "data": ["occupancy-batch-1"],
    "customProperties": {
      "category": "occupancy",
      "batch": "1"
    },
    "audit": {
      "createdBy": "user@cbre.com",
      "createdTs": "2025-01-19T10:30:00Z",
      "lastModifiedBy": "user@cbre.com",
      "lastModifiedTs": "2025-01-19T10:30:00Z"
    }
  },
  {
    "id": "unique-id-2",
    "fileType": "OCCUPANCY",
    "name": "Batch Occupancy File 2",
    "url": "https://example.com/batch-file-2.pdf",
    "buildingId": "LUS140664",
    "data": ["occupancy-batch-2"],
    "customProperties": {
      "category": "occupancy",
      "batch": "2"
    },
    "audit": {
      "createdBy": "user@cbre.com",
      "createdTs": "2025-01-19T10:30:00Z",
      "lastModifiedBy": "user@cbre.com",
      "lastModifiedTs": "2025-01-19T10:30:00Z"
    }
  }
]
```

---

### TC-02: Batch Upload Multiple FOREIGN_REFERENCES Files

| Field | Details |
|-------|---------|
| **Test ID** | TC-02 |
| **Test Name** | Batch upload multiple FOREIGN_REFERENCES files |
| **Objective** | Verify batch upload of 2 FOREIGN_REFERENCES files |
| **Test Data** | 2 FOREIGN_REFERENCES files with different sources |

**Test Steps:**

| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Prepare metadata with 2 FOREIGN_REFERENCES files | Metadata ready |
| 2 | Send POST request | Request sent |
| 3 | Verify status code 200 | Success |
| 4 | Verify both files have type FOREIGN_REFERENCES | Types match |
| 5 | Verify custom properties preserved | source="external" for file 1 |
| 6 | Verify custom properties preserved | source="internal" for file 2 |

**Validation Points:**
- ✅ Status Code: 200
- ✅ fileType = "FOREIGN_REFERENCES" for both
- ✅ Custom properties intact
- ✅ Different metadata maintained

---

### TC-03: Batch Upload Mixed File Types

| Field | Details |
|-------|---------|
| **Test ID** | TC-03 |
| **Test Name** | Batch upload with mixed OCCUPANCY and FOREIGN_REFERENCES |
| **Objective** | Verify batch upload supports different file types in same request |

**Test Steps:**

| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Prepare metadata with 1 OCCUPANCY + 1 FOREIGN_REFERENCES | Mixed types |
| 2 | Send POST request | Request sent |
| 3 | Verify status code 200 | Success |
| 4 | Verify response length = 2 | Both files created |
| 5 | Verify first file type = OCCUPANCY | Correct type |
| 6 | Verify second file type = FOREIGN_REFERENCES | Correct type |

**Validation Points:**
- ✅ Status Code: 200
- ✅ Mixed file types supported
- ✅ No cross-contamination of metadata

---

### TC-04: Batch Upload Minimal Metadata

| Field | Details |
|-------|---------|
| **Test ID** | TC-04 |
| **Test Name** | Batch upload with minimal required metadata only |
| **Objective** | Verify optional fields are truly optional |

**Test Steps:**

| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Prepare metadata with only required fields | No customProperties or data |
| 2 | Send POST request | Request sent |
| 3 | Verify status code 200 | Success |
| 4 | Verify files created | Both files have IDs |

**Validation Points:**
- ✅ Status Code: 200
- ✅ Optional fields not required
- ✅ Files created successfully

---

### TC-05: Batch Upload Single File

| Field | Details |
|-------|---------|
| **Test ID** | TC-05 |
| **Test Name** | Batch upload with single file only |
| **Objective** | Verify batch endpoint works with array of 1 file |

**Test Steps:**

| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Prepare metadata array with 1 file | Array length = 1 |
| 2 | Send POST request | Request sent |
| 3 | Verify status code 200 | Success |
| 4 | Verify response length = 1 | Single file returned |

**Validation Points:**
- ✅ Status Code: 200
- ✅ Single file batch supported

---

### TC-06: Empty Metadata Array

| Field | Details |
|-------|---------|
| **Test ID** | TC-06 |
| **Test Name** | Batch upload with empty metadata array |
| **Objective** | Verify empty array is rejected |

**Test Steps:**

| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Send metadata = [] | Empty array |
| 2 | Send POST request | Request sent |
| 3 | Verify status code 400 | Bad Request |

**Validation Points:**
- ✅ Status Code: 400
- ✅ Error message mentions metadata

---

### TC-07: Missing Metadata Field

| Field | Details |
|-------|---------|
| **Test ID** | TC-07 |
| **Test Name** | Batch upload without metadata field |
| **Objective** | Verify metadata field is required |

**Test Steps:**

| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Send request without metadata field | No metadata |
| 2 | Send POST request | Request sent |
| 3 | Verify status code 400 | Bad Request |

**Validation Points:**
- ✅ Status Code: 400
- ✅ Metadata field required

---

### TC-08: Missing fileType

| Field | Details |
|-------|---------|
| **Test ID** | TC-08 |
| **Test Name** | Batch upload with missing fileType |
| **Objective** | Verify fileType is required field |

**Test Steps:**

| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Prepare metadata without fileType | Missing required field |
| 2 | Send POST request | Request sent |
| 3 | Verify status code 400 | Bad Request |

**Validation Points:**
- ✅ Status Code: 400
- ✅ fileType validation triggered

---

### TC-09 to TC-13: Missing Required Fields & Invalid Values

Similar test structure for:
- **TC-09**: Missing name field
- **TC-10**: Missing buildingId field
- **TC-11**: Missing url field
- **TC-12**: Invalid fileType value (not OCCUPANCY or FOREIGN_REFERENCES)
- **TC-13**: Invalid buildingId format

All expect:
- ✅ Status Code: 400
- ✅ Appropriate error message

---

### TC-14: Malformed JSON

| Field | Details |
|-------|---------|
| **Test ID** | TC-14 |
| **Test Name** | Batch upload with malformed metadata JSON |
| **Objective** | Verify JSON schema validation |

**Test Steps:**

| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Send metadata as object instead of array | Wrong type |
| 2 | Send POST request | Request sent |
| 3 | Verify status code 400 | Bad Request |

**Validation Points:**
- ✅ Status Code: 400
- ✅ Schema validation fails

---

### TC-15: Unauthorized Access

| Field | Details |
|-------|---------|
| **Test ID** | TC-15 |
| **Test Name** | Batch upload without authentication |
| **Objective** | Verify authentication is required |

**Test Steps:**

| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Send request without Authorization headers | No auth |
| 2 | Send POST request | Request sent |
| 3 | Verify status code 401 | Unauthorized |

**Validation Points:**
- ✅ Status Code: 401
- ✅ Authentication enforced

---

## Response Schema Validation

### Success Response (200)
```typescript
interface BatchUploadResponse {
  // Array of uploaded files
  files: Array<{
    id: string;                    // Unique identifier
    fileType: "OCCUPANCY" | "FOREIGN_REFERENCES";
    name: string;                  // File name
    url: string;                   // File URL
    buildingId: string;            // Building identifier
    data?: string[];               // Optional data array
    customProperties?: Record<string, any>;  // Optional custom props
    audit: {
      createdBy: string;           // Email of creator
      createdTs: string;           // ISO 8601 timestamp
      lastModifiedBy: string;      // Email of modifier
      lastModifiedTs: string;      // ISO 8601 timestamp
    };
  }>;
}
```

### Error Response (400/401)
```typescript
interface ErrorResponse {
  errorCode: string;               // HTTP status code as string
  message: string;                 // Error description
  httpStatus: string;              // HTTP status text
}
```

---

## Validation Points Matrix

| Validation Type | Check | Expected Value |
|----------------|-------|----------------|
| **Status Codes** | Success | 200 OK |
| | Bad Request | 400 |
| | Unauthorized | 401 |
| **Response Type** | Success response | Array |
| | Array length | Matches metadata count |
| **Data Integrity** | Unique IDs | Each file has unique ID |
| | File types | Match request |
| | Building IDs | Match request |
| | Custom properties | Preserved correctly |
| | Data arrays | Preserved correctly |
| **Audit Trail** | createdBy | Valid email |
| | createdTs | Valid ISO 8601 date |
| | lastModifiedBy | Valid email |
| | lastModifiedTs | Valid ISO 8601 date |
| | Timestamp logic | createdTs ≈ lastModifiedTs |
| **Performance** | Response time (2 files) | < 3000ms |
| | Response time (single) | < 1500ms |
| **Schema** | Response structure | Matches interface |
| | Required fields | All present |
| | Data types | Correct types |

---

## Sample Playwright Automation Script

```typescript
import { test, expect } from '@playwright/test';

// Configuration
const BASE_URL = 'https://api-dev-eos.cbre.com/ixm';
const BUILDING_ID = 'LUS140664';

// Test data
const testData = {
  occupancyFiles: [
    {
      fileType: 'OCCUPANCY',
      name: 'Batch Occupancy File 1',
      url: 'https://example.com/batch-file-1.pdf',
      buildingId: BUILDING_ID,
      data: ['occupancy-batch-1'],
      customProperties: {
        category: 'occupancy',
        batch: '1'
      }
    },
    {
      fileType: 'OCCUPANCY',
      name: 'Batch Occupancy File 2',
      url: 'https://example.com/batch-file-2.pdf',
      buildingId: BUILDING_ID,
      data: ['occupancy-batch-2'],
      customProperties: {
        category: 'occupancy',
        batch: '2'
      }
    }
  ],
  foreignReferences: [
    {
      fileType: 'FOREIGN_REFERENCES',
      name: 'Batch Foreign Ref 1',
      url: 'https://example.com/foreign-1.json',
      buildingId: BUILDING_ID,
      data: ['ref-1', 'ref-2'],
      customProperties: {
        source: 'external',
        verified: 'true'
      }
    },
    {
      fileType: 'FOREIGN_REFERENCES',
      name: 'Batch Foreign Ref 2',
      url: 'https://example.com/foreign-2.json',
      buildingId: BUILDING_ID,
      data: ['ref-3', 'ref-4'],
      customProperties: {
        source: 'internal',
        verified: 'false'
      }
    }
  ]
};

// Authentication helper
async function getAuthTokens() {
  // Implement your Azure AD OAuth2 authentication flow
  // This is a placeholder
  return {
    accessToken: process.env.ACCESS_TOKEN || '',
    idToken: process.env.ID_TOKEN || ''
  };
}

test.describe('IXM File Batch Upload API Tests', () => {
  let authTokens: { accessToken: string; idToken: string };

  test.beforeAll(async () => {
    authTokens = await getAuthTokens();
    console.log('🔐 Authentication tokens obtained');
  });

  test('TC-01: Batch upload multiple OCCUPANCY files successfully', async ({ request }) => {
    console.log('📤 Testing batch upload of 2 OCCUPANCY files...');
    
    const startTime = Date.now();
    
    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken,
        'Content-Type': 'multipart/form-data'
      },
      multipart: {
        metadata: JSON.stringify(testData.occupancyFiles)
      }
    });

    const responseTime = Date.now() - startTime;
    console.log(`⏱️  Response time: ${responseTime}ms`);

    // Validate status code
    expect(response.status()).toBe(200);
    console.log('✅ Status code: 200 OK');

    // Validate response time
    expect(responseTime).toBeLessThan(3000);
    console.log(`✅ Response time < 3000ms`);

    const responseBody = await response.json();

    // Validate response is array
    expect(Array.isArray(responseBody)).toBeTruthy();
    expect(responseBody).toHaveLength(2);
    console.log('✅ Response is array with 2 files');

    // Validate first file
    const file1 = responseBody[0];
    expect(file1).toHaveProperty('id');
    expect(file1.id).toBeTruthy();
    expect(file1.fileType).toBe('OCCUPANCY');
    expect(file1.name).toBe('Batch Occupancy File 1');
    expect(file1.buildingId).toBe(BUILDING_ID);
    expect(file1.audit).toHaveProperty('createdBy');
    expect(file1.audit).toHaveProperty('createdTs');
    expect(file1.audit).toHaveProperty('lastModifiedBy');
    expect(file1.audit).toHaveProperty('lastModifiedTs');
    expect(file1.customProperties.category).toBe('occupancy');
    expect(file1.customProperties.batch).toBe('1');
    console.log('✅ File 1 validation passed');

    // Validate second file
    const file2 = responseBody[1];
    expect(file2).toHaveProperty('id');
    expect(file2.id).toBeTruthy();
    expect(file2.fileType).toBe('OCCUPANCY');
    expect(file2.name).toBe('Batch Occupancy File 2');
    expect(file2.customProperties.batch).toBe('2');
    console.log('✅ File 2 validation passed');

    // Validate unique IDs
    expect(file1.id).not.toBe(file2.id);
    console.log('✅ Unique IDs confirmed');

    // Validate timestamp logic
    const createdDate1 = new Date(file1.audit.createdTs);
    const modifiedDate1 = new Date(file1.audit.lastModifiedTs);
    expect(Math.abs(createdDate1.getTime() - modifiedDate1.getTime())).toBeLessThan(1000);
    console.log('✅ Audit timestamps logical');

    console.log('📊 Test Summary:', {
      filesUploaded: responseBody.length,
      responseTime: `${responseTime}ms`,
      fileIds: responseBody.map(f => f.id)
    });
  });

  test('TC-02: Batch upload multiple FOREIGN_REFERENCES files', async ({ request }) => {
    console.log('📤 Testing batch upload of 2 FOREIGN_REFERENCES files...');

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(testData.foreignReferences)
      }
    });

    expect(response.status()).toBe(200);
    const responseBody = await response.json();

    expect(responseBody[0].fileType).toBe('FOREIGN_REFERENCES');
    expect(responseBody[0].customProperties.source).toBe('external');
    expect(responseBody[1].fileType).toBe('FOREIGN_REFERENCES');
    expect(responseBody[1].customProperties.source).toBe('internal');
    
    console.log('✅ FOREIGN_REFERENCES files uploaded successfully');
  });

  test('TC-03: Batch upload with mixed file types', async ({ request }) => {
    console.log('📤 Testing mixed file types...');

    const mixedMetadata = [
      testData.occupancyFiles[0],
      testData.foreignReferences[0]
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(mixedMetadata)
      }
    });

    expect(response.status()).toBe(200);
    const responseBody = await response.json();
    
    expect(responseBody).toHaveLength(2);
    expect(responseBody[0].fileType).toBe('OCCUPANCY');
    expect(responseBody[1].fileType).toBe('FOREIGN_REFERENCES');
    
    console.log('✅ Mixed file types supported');
  });

  test('TC-04: Batch upload with minimal metadata', async ({ request }) => {
    console.log('📤 Testing minimal metadata...');

    const minimalMetadata = [
      {
        fileType: 'OCCUPANCY',
        name: 'Minimal File 1',
        url: 'https://example.com/minimal-1.pdf',
        buildingId: BUILDING_ID
      },
      {
        fileType: 'OCCUPANCY',
        name: 'Minimal File 2',
        url: 'https://example.com/minimal-2.pdf',
        buildingId: BUILDING_ID
      }
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(minimalMetadata)
      }
    });

    expect(response.status()).toBe(200);
    const responseBody = await response.json();
    
    expect(responseBody).toHaveLength(2);
    expect(responseBody[0].name).toBe('Minimal File 1');
    expect(responseBody[1].name).toBe('Minimal File 2');
    
    console.log('✅ Minimal metadata accepted');
  });

  test('TC-05: Batch upload with single file', async ({ request }) => {
    console.log('📤 Testing single file batch...');

    const singleMetadata = [
      {
        fileType: 'OCCUPANCY',
        name: 'Single Batch File',
        url: 'https://example.com/single.pdf',
        buildingId: BUILDING_ID,
        customProperties: { test: 'single' }
      }
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(singleMetadata)
      }
    });

    expect(response.status()).toBe(200);
    const responseBody = await response.json();
    
    expect(responseBody).toHaveLength(1);
    expect(responseBody[0].name).toBe('Single Batch File');
    
    console.log('✅ Single file batch works');
  });

  test('TC-06: Empty metadata array returns 400', async ({ request }) => {
    console.log('🚫 Testing empty metadata array...');

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify([])
      }
    });

    expect(response.status()).toBe(400);
    console.log('✅ Empty array rejected with 400');
  });

  test('TC-07: Missing metadata field returns 400', async ({ request }) => {
    console.log('🚫 Testing missing metadata field...');

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      }
      // No multipart data at all
    });

    expect(response.status()).toBe(400);
    console.log('✅ Missing metadata rejected with 400');
  });

  test('TC-08: Missing fileType returns 400', async ({ request }) => {
    console.log('🚫 Testing missing fileType...');

    const invalidMetadata = [
      {
        // Missing fileType
        name: 'Missing FileType',
        url: 'https://example.com/missing.pdf',
        buildingId: BUILDING_ID
      }
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(invalidMetadata)
      }
    });

    expect(response.status()).toBe(400);
    console.log('✅ Missing fileType rejected with 400');
  });

  test('TC-09: Missing name returns 400', async ({ request }) => {
    console.log('🚫 Testing missing name...');

    const invalidMetadata = [
      {
        fileType: 'OCCUPANCY',
        // Missing name
        url: 'https://example.com/missing.pdf',
        buildingId: BUILDING_ID
      }
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(invalidMetadata)
      }
    });

    expect(response.status()).toBe(400);
    console.log('✅ Missing name rejected with 400');
  });

  test('TC-10: Missing buildingId returns 400', async ({ request }) => {
    console.log('🚫 Testing missing buildingId...');

    const invalidMetadata = [
      {
        fileType: 'OCCUPANCY',
        name: 'Missing BuildingId',
        url: 'https://example.com/missing.pdf'
        // Missing buildingId
      }
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(invalidMetadata)
      }
    });

    expect(response.status()).toBe(400);
    console.log('✅ Missing buildingId rejected with 400');
  });

  test('TC-11: Missing url returns 400', async ({ request }) => {
    console.log('🚫 Testing missing url...');

    const invalidMetadata = [
      {
        fileType: 'OCCUPANCY',
        name: 'Missing URL',
        buildingId: BUILDING_ID
        // Missing url
      }
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(invalidMetadata)
      }
    });

    expect(response.status()).toBe(400);
    console.log('✅ Missing url rejected with 400');
  });

  test('TC-12: Invalid fileType returns 400', async ({ request }) => {
    console.log('🚫 Testing invalid fileType...');

    const invalidMetadata = [
      {
        fileType: 'INVALID_TYPE',
        name: 'Invalid Type',
        url: 'https://example.com/invalid.pdf',
        buildingId: BUILDING_ID
      }
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(invalidMetadata)
      }
    });

    expect(response.status()).toBe(400);
    console.log('✅ Invalid fileType rejected with 400');
  });

  test('TC-13: Invalid buildingId format returns 400', async ({ request }) => {
    console.log('🚫 Testing invalid buildingId format...');

    const invalidMetadata = [
      {
        fileType: 'OCCUPANCY',
        name: 'Invalid BuildingId',
        url: 'https://example.com/invalid.pdf',
        buildingId: 'INVALID-FORMAT-123'
      }
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(invalidMetadata)
      }
    });

    expect(response.status()).toBe(400);
    console.log('✅ Invalid buildingId rejected with 400');
  });

  test('TC-14: Malformed JSON returns 400', async ({ request }) => {
    console.log('🚫 Testing malformed JSON...');

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify({ invalid: 'not an array' })
      }
    });

    expect(response.status()).toBe(400);
    console.log('✅ Malformed JSON rejected with 400');
  });

  test('TC-15: Unauthorized access returns 401', async ({ request }) => {
    console.log('🚫 Testing unauthorized access...');

    const response = await request.post(`${BASE_URL}/file/batch`, {
      // No authorization headers
      multipart: {
        metadata: JSON.stringify(testData.occupancyFiles)
      }
    });

    expect(response.status()).toBe(401);
    console.log('✅ Unauthorized access rejected with 401');
  });
});

// Performance tests
test.describe('Performance Tests', () => {
  let authTokens: { accessToken: string; idToken: string };

  test.beforeAll(async () => {
    authTokens = await getAuthTokens();
  });

  test('Response time for 2 files should be under 3 seconds', async ({ request }) => {
    const startTime = Date.now();

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(testData.occupancyFiles)
      }
    });

    const responseTime = Date.now() - startTime;

    expect(response.status()).toBe(200);
    expect(responseTime).toBeLessThan(3000);
    
    console.log(`⚡ Performance: ${responseTime}ms for 2 files`);
  });

  test('Response time for single file should be under 1.5 seconds', async ({ request }) => {
    const startTime = Date.now();

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify([testData.occupancyFiles[0]])
      }
    });

    const responseTime = Date.now() - startTime;

    expect(response.status()).toBe(200);
    expect(responseTime).toBeLessThan(1500);
    
    console.log(`⚡ Performance: ${responseTime}ms for 1 file`);
  });
});
```

---

## Database Validation Queries (Optional)

If database validation is required, use these SQL queries:

```sql
-- Verify files were inserted
SELECT 
  id,
  fileType,
  name,
  buildingId,
  createdBy,
  createdTs,
  customProperties
FROM ixm.files
WHERE buildingId = 'LUS140664'
  AND createdTs >= NOW() - INTERVAL '5 minutes'
ORDER BY createdTs DESC;

-- Count files created in last minute
SELECT COUNT(*) as recent_files
FROM ixm.files
WHERE buildingId = 'LUS140664'
  AND createdTs >= NOW() - INTERVAL '1 minute';

-- Verify audit trail
SELECT 
  id,
  name,
  createdBy,
  createdTs,
  lastModifiedBy,
  lastModifiedTs,
  (lastModifiedTs - createdTs) as time_diff
FROM ixm.files
WHERE id IN ('file-id-1', 'file-id-2');

-- Verify custom properties stored correctly
SELECT 
  id,
  name,
  customProperties::json->>'category' as category,
  customProperties::json->>'batch' as batch
FROM ixm.files
WHERE customProperties IS NOT NULL
  AND buildingId = 'LUS140664'
ORDER BY createdTs DESC
LIMIT 10;

-- Verify no duplicate IDs
SELECT id, COUNT(*) as count
FROM ixm.files
GROUP BY id
HAVING COUNT(*) > 1;
```

---

## Running Tests

### Using Cucumber (Current Framework)
```bash
# Run all batch tests
npm run testDebugIxm "@ixm-file-batch"

# Run functional tests only
npm run testDebugIxm "@ixm-file-batch and @functional"

# Run error tests only
npm run testDebugIxm "@ixm-file-batch and @error"

# Run specific scenario
npm run testDebugIxm "@ixm-file-batch" --name "Batch upload multiple OCCUPANCY"
```

### Using Playwright
```bash
# Install Playwright
npm install -D @playwright/test

# Run all tests
npx playwright test

# Run specific test file
npx playwright test file-batch.spec.ts

# Run with UI mode
npx playwright test --ui

# Run specific test
npx playwright test -g "TC-01"

# Generate HTML report
npx playwright test --reporter=html
```

---

## Test Environment Setup

### Prerequisites
1. Node.js v18+ installed
2. Valid Azure AD credentials
3. Access to IXM API (dev/staging environment)
4. Test building ID exists: `LUS140664`

### Environment Variables
Create `.env` file:
```bash
BASEURL=https://api-dev-eos.cbre.com
AZURE_USERNAME=test.user@cbre.com
AZURE_PASSWORD=your-secure-password
ACCESS_TOKEN=your-access-token
ID_TOKEN=your-id-token
```

---

## Test Data Management

### Valid Test Data
- **Building ID**: `LUS140664`
- **File Types**: `OCCUPANCY`, `FOREIGN_REFERENCES`
- **Valid URLs**: Any HTTPS URL
- **Custom Properties**: Any valid JSON object

### Test Data Cleanup
After tests, clean up created files:
```bash
# Script to delete test files
DELETE FROM ixm.files 
WHERE buildingId = 'LUS140664'
  AND name LIKE 'Batch%'
  AND createdTs >= NOW() - INTERVAL '1 hour';
```

---

## Expected Test Results

| Test Case | Expected Status | Expected Response Time |
|-----------|----------------|----------------------|
| TC-01 | ✅ Pass | < 3000ms |
| TC-02 | ✅ Pass | < 3000ms |
| TC-03 | ✅ Pass | < 3000ms |
| TC-04 | ✅ Pass | < 3000ms |
| TC-05 | ✅ Pass | < 1500ms |
| TC-06 | ✅ Pass | < 500ms |
| TC-07 | ✅ Pass | < 500ms |
| TC-08 | ✅ Pass | < 500ms |
| TC-09 | ✅ Pass | < 500ms |
| TC-10 | ✅ Pass | < 500ms |
| TC-11 | ✅ Pass | < 500ms |
| TC-12 | ✅ Pass | < 500ms |
| TC-13 | ✅ Pass | < 500ms |
| TC-14 | ✅ Pass | < 500ms |
| TC-15 | ✅ Pass | < 500ms |

**Total Duration**: ~30 seconds (with authentication)  
**Expected Pass Rate**: 100% (15/15)

---

## Troubleshooting

### Common Issues

1. **401 Unauthorized**
   - Check authentication tokens
   - Verify tokens haven't expired
   - Confirm user has proper permissions

2. **400 Bad Request**
   - Validate JSON structure
   - Check all required fields present
   - Verify field types match schema

3. **Timeout Errors**
   - Check network connectivity
   - Verify API endpoint is accessible
   - Increase timeout settings if needed

4. **Schema Validation Failures**
   - Ensure response matches expected structure
   - Check for API version changes
   - Verify field names match exactly

---

## Success Criteria

✅ All 15 test cases pass  
✅ Response times within acceptable limits  
✅ No data corruption or loss  
✅ Proper error handling for invalid inputs  
✅ Authentication/authorization working  
✅ Response schema matches specification  
✅ Database records created correctly (if validated)  
✅ Audit trail populated accurately  

---

## Test Report Template

**Test Execution Report**

| Metric | Value |
|--------|-------|
| **Date** | 2025-01-19 |
| **Environment** | DEV |
| **Total Tests** | 15 |
| **Passed** | 15 |
| **Failed** | 0 |
| **Pass Rate** | 100% |
| **Duration** | 32 seconds |
| **Avg Response Time** | 1,245ms |

**Issues Found**: None  
**Blocker Issues**: None  
**Notes**: All tests passed successfully
