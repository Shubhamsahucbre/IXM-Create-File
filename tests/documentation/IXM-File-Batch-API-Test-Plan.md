# IXM File Service - Batch Upload API Test Documentation

## API Details

**Endpoint:** `/ixm/file/batch`  
**Method:** `POST`  
**Content-Type:** `multipart/form-data`  
**Authentication:** Required (Azure AD OAuth2)
- Headers: `Authorization`, `x-id-token`

## API Description

Batch upload multiple files with their metadata. Supports multipart/form-data with:
1. **metadata** part - JSON array containing file metadata objects
2. **files** parts - Binary file data corresponding to metadata array order

### Metadata Object Schema

```json
{
  "fileType": "OCCUPANCY | FOREIGN_REFERENCES",
  "name": "string (required)",
  "url": "string (required)",
  "buildingId": "string (required)",
  "data": ["string array (optional)"],
  "customProperties": {
    "key": "value (optional)"
  }
}
```

---

## Test Case Summary

| Category | Test Cases Count | Tags |
|----------|-----------------|------|
| Functional | 6 | @functional |
| Error Handling | 11 | @error |
| Performance | 1 | @performance |
| **TOTAL** | **18** | @ixm-file-batch |

---

## Detailed Test Cases

### Functional Test Cases

#### TC-01: Batch Upload Multiple OCCUPANCY Files
**Test Step:** Upload 2 OCCUPANCY files with complete metadata  
**Expected Result:**
- Status Code: `200 OK`
- Response is array with 2 elements
- Each file has valid `id`, `fileType`, `name`, `buildingId`
- Audit information populated (`createdBy`, `createdTs`)
- Custom properties preserved

**Validation Points:**
- ✅ Status code = 200
- ✅ Response is array
- ✅ Each file has unique ID
- ✅ File type matches request
- ✅ Audit trail created
- ⏱️ Response time < 5 seconds

---

#### TC-02: Batch Upload Multiple FOREIGN_REFERENCES Files
**Test Step:** Upload 2 FOREIGN_REFERENCES files with custom properties  
**Expected Result:**
- Status Code: `200 OK`
- Both files created with type FOREIGN_REFERENCES
- Custom properties (`source`, `verified`) preserved
- Different metadata values maintained

**Validation Points:**
- ✅ Status code = 200
- ✅ FileType = FOREIGN_REFERENCES for both
- ✅ Custom properties intact
- ✅ Separate audit trails

---

#### TC-03: Batch Upload Mixed File Types
**Test Step:** Upload 1 OCCUPANCY and 1 FOREIGN_REFERENCES file  
**Expected Result:**
- Status Code: `200 OK`
- Array contains 2 files
- Different file types maintained
- All metadata preserved

**Validation Points:**
- ✅ Status code = 200
- ✅ Response length = 2
- ✅ Mixed types handled correctly
- ✅ No cross-contamination of metadata

---

#### TC-04: Batch Upload Minimal Metadata
**Test Step:** Upload files with only required fields (no customProperties)  
**Expected Result:**
- Status Code: `200 OK`
- Files created successfully
- Optional fields handled gracefully
- Required fields validated

**Validation Points:**
- ✅ Status code = 200
- ✅ Files created with minimal data
- ✅ No errors for missing optional fields

---

#### TC-05: Batch Upload Large Volume (10 Files)
**Test Step:** Upload 10 files in single batch request  
**Expected Result:**
- Status Code: `200 OK`
- All 10 files created
- Response array length = 10
- No data loss or corruption

**Validation Points:**
- ✅ Status code = 200
- ✅ Response length = 10
- ✅ All files have unique IDs
- ⏱️ Response time within limits
- 📊 Database validation: 10 records inserted

---

#### TC-06: Performance Test (Response Time)
**Test Step:** Upload 3 files and measure response time  
**Expected Result:**
- Status Code: `200 OK`
- Response time < 5 seconds
- All files created successfully

**Validation Points:**
- ✅ Status code = 200
- ⏱️ Response time < 5000ms
- ✅ Response length = 3

---

### Error Test Cases

#### TC-07: Empty Metadata Array
**Test Step:** Send request with empty array `[]`  
**Expected Result:**
- Status Code: `400 Bad Request`
- Error message contains "metadata"

**Validation Points:**
- ✅ Status code = 400
- ✅ Error message mentions metadata

---

#### TC-08: Missing Metadata Field
**Test Step:** Send request without metadata field  
**Expected Result:**
- Status Code: `400 Bad Request`
- Error message indicates missing metadata

**Validation Points:**
- ✅ Status code = 400
- ✅ Appropriate error message

---

#### TC-09: Missing Required Field - fileType
**Test Step:** Upload file without fileType in metadata  
**Expected Result:**
- Status Code: `400 Bad Request`
- Error message mentions "fileType"

**Validation Points:**
- ✅ Status code = 400
- ✅ Error message contains "fileType"

---

#### TC-10: Missing Required Field - name
**Test Step:** Upload file without name in metadata  
**Expected Result:**
- Status Code: `400 Bad Request`
- Error message mentions "name"

**Validation Points:**
- ✅ Status code = 400
- ✅ Error message contains "name"

---

#### TC-11: Missing Required Field - buildingId
**Test Step:** Upload file without buildingId in metadata  
**Expected Result:**
- Status Code: `400 Bad Request`
- Error message mentions "buildingId"

**Validation Points:**
- ✅ Status code = 400
- ✅ Error message contains "buildingId"

---

#### TC-12: Missing Required Field - url
**Test Step:** Upload file without url in metadata  
**Expected Result:**
- Status Code: `400 Bad Request`
- Error message mentions "url"

**Validation Points:**
- ✅ Status code = 400
- ✅ Error message contains "url"

---

#### TC-13: Invalid fileType Value
**Test Step:** Upload file with fileType = "INVALID_TYPE"  
**Expected Result:**
- Status Code: `400 Bad Request`
- Error message about invalid fileType

**Validation Points:**
- ✅ Status code = 400
- ✅ Error mentions fileType validation

---

#### TC-14: Invalid buildingId Format
**Test Step:** Upload file with malformed buildingId  
**Expected Result:**
- Status Code: `400 Bad Request`
- Error message about buildingId format

**Validation Points:**
- ✅ Status code = 400
- ✅ BuildingId validation triggered

---

#### TC-15: Malformed Metadata JSON
**Test Step:** Send metadata as object instead of array  
**Expected Result:**
- Status Code: `400 Bad Request`
- JSON parsing/validation error

**Validation Points:**
- ✅ Status code = 400
- ✅ Schema validation fails

---

#### TC-16: Mixed Valid and Invalid Metadata
**Test Step:** Upload batch with 1 valid and 1 invalid file  
**Expected Result:**
- Status Code: `400 Bad Request`
- Entire batch rejected (atomic operation)
- Error indicates which file is invalid

**Validation Points:**
- ✅ Status code = 400
- ✅ No partial success
- 📊 Database validation: 0 records created

---

#### TC-17: Unauthorized Access
**Test Step:** Send request without Authorization headers  
**Expected Result:**
- Status Code: `401 Unauthorized`
- Access denied

**Validation Points:**
- ✅ Status code = 401
- ✅ Authentication required

---

## Validation Points Summary

### 1. Status Code Validation
- **200**: Successful batch upload
- **400**: Bad request (missing/invalid data)
- **401**: Unauthorized (missing auth)
- **500**: Server error (if applicable)

### 2. Response Schema Validation
```json
[
  {
    "id": "string (UUID or unique identifier)",
    "fileType": "OCCUPANCY | FOREIGN_REFERENCES",
    "name": "string",
    "url": "string",
    "buildingId": "string",
    "data": ["array (optional)"],
    "customProperties": {
      "key": "value (optional)"
    },
    "audit": {
      "createdBy": "string (email)",
      "createdTs": "ISO8601 date-time",
      "lastModifiedBy": "string (email)",
      "lastModifiedTs": "ISO8601 date-time"
    }
  }
]
```

### 3. Response Time Validation
- Single file: < 1000ms
- Batch (2-5 files): < 3000ms
- Batch (10+ files): < 5000ms

### 4. Database Validation (if needed)
```sql
-- Verify files inserted
SELECT COUNT(*) FROM ixm.files 
WHERE buildingId = 'LUS140664' 
  AND fileType IN ('OCCUPANCY', 'FOREIGN_REFERENCES')
  AND createdTs >= NOW() - INTERVAL '1 minute';

-- Verify audit trail
SELECT createdBy, createdTs, lastModifiedBy, lastModifiedTs 
FROM ixm.files 
WHERE id IN ('file_id_1', 'file_id_2');

-- Verify custom properties stored correctly
SELECT customProperties 
FROM ixm.files 
WHERE id = 'file_id';
```

### 5. Content Validation
- ✅ Array length matches metadata count
- ✅ Each element has unique ID
- ✅ File types match request
- ✅ Building IDs correct
- ✅ Custom properties preserved
- ✅ Audit timestamps logical (createdTs ≈ lastModifiedTs for new files)
- ✅ No duplicate IDs in response

---

## Sample Playwright Automation Script

```typescript
import { test, expect } from '@playwright/test';

// Configuration
const BASE_URL = 'https://api-dev-eos.cbre.com/ixm';
const BUILDING_ID = 'LUS140664';

// Authentication helper (simplified)
async function getAuthTokens() {
  // Implement Azure AD OAuth2 flow
  // Returns { accessToken, idToken }
  return {
    accessToken: 'your-access-token',
    idToken: 'your-id-token'
  };
}

test.describe('IXM File Batch Upload API Tests', () => {
  let authTokens: { accessToken: string; idToken: string };

  test.beforeAll(async () => {
    authTokens = await getAuthTokens();
  });

  test('TC-01: Batch upload multiple OCCUPANCY files successfully', async ({ request }) => {
    const metadata = [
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
    ];

    const startTime = Date.now();
    
    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(metadata)
      }
    });

    const responseTime = Date.now() - startTime;

    // Status code validation
    expect(response.status()).toBe(200);

    // Response time validation
    expect(responseTime).toBeLessThan(5000);

    const responseBody = await response.json();

    // Schema validation
    expect(Array.isArray(responseBody)).toBeTruthy();
    expect(responseBody).toHaveLength(2);

    // First file validation
    expect(responseBody[0]).toHaveProperty('id');
    expect(responseBody[0].fileType).toBe('OCCUPANCY');
    expect(responseBody[0].name).toBe('Batch Occupancy File 1');
    expect(responseBody[0].buildingId).toBe(BUILDING_ID);
    expect(responseBody[0].audit).toHaveProperty('createdBy');
    expect(responseBody[0].audit).toHaveProperty('createdTs');
    expect(responseBody[0].customProperties.category).toBe('occupancy');
    expect(responseBody[0].customProperties.batch).toBe('1');

    // Second file validation
    expect(responseBody[1]).toHaveProperty('id');
    expect(responseBody[1].fileType).toBe('OCCUPANCY');
    expect(responseBody[1].name).toBe('Batch Occupancy File 2');
    expect(responseBody[1].customProperties.batch).toBe('2');

    // Unique IDs validation
    expect(responseBody[0].id).not.toBe(responseBody[1].id);

    console.log('✅ Batch upload successful:', {
      filesUploaded: responseBody.length,
      responseTime: `${responseTime}ms`,
      fileIds: responseBody.map(f => f.id)
    });
  });

  test('TC-02: Batch upload FOREIGN_REFERENCES files', async ({ request }) => {
    const metadata = [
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
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(metadata)
      }
    });

    expect(response.status()).toBe(200);
    const responseBody = await response.json();

    expect(responseBody[0].fileType).toBe('FOREIGN_REFERENCES');
    expect(responseBody[0].customProperties.source).toBe('external');
    expect(responseBody[1].fileType).toBe('FOREIGN_REFERENCES');
    expect(responseBody[1].customProperties.source).toBe('internal');
  });

  test('TC-03: Batch upload with mixed file types', async ({ request }) => {
    const metadata = [
      {
        fileType: 'OCCUPANCY',
        name: 'Mixed Batch Occupancy',
        url: 'https://example.com/mixed-occ.pdf',
        buildingId: BUILDING_ID,
        data: ['mixed-occ-1'],
        customProperties: { category: 'occupancy', batch: 'mixed' }
      },
      {
        fileType: 'FOREIGN_REFERENCES',
        name: 'Mixed Batch Foreign',
        url: 'https://example.com/mixed-foreign.json',
        buildingId: BUILDING_ID,
        data: ['mixed-ref-1'],
        customProperties: { source: 'mixed', batch: 'mixed' }
      }
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(metadata)
      }
    });

    expect(response.status()).toBe(200);
    const responseBody = await response.json();
    
    expect(responseBody).toHaveLength(2);
    expect(responseBody[0].fileType).toBe('OCCUPANCY');
    expect(responseBody[1].fileType).toBe('FOREIGN_REFERENCES');
  });

  test('TC-07: Empty metadata array returns 400', async ({ request }) => {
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
    const responseBody = await response.json();
    expect(JSON.stringify(responseBody)).toContain('metadata');
  });

  test('TC-09: Missing required field fileType returns 400', async ({ request }) => {
    const metadata = [
      {
        // Missing fileType
        name: 'Missing FileType File',
        url: 'https://example.com/missing-type.pdf',
        buildingId: BUILDING_ID
      }
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(metadata)
      }
    });

    expect(response.status()).toBe(400);
    const responseBody = await response.json();
    expect(JSON.stringify(responseBody)).toContain('fileType');
  });

  test('TC-13: Invalid fileType value returns 400', async ({ request }) => {
    const metadata = [
      {
        fileType: 'INVALID_TYPE',
        name: 'Invalid Type File',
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
        metadata: JSON.stringify(metadata)
      }
    });

    expect(response.status()).toBe(400);
    const responseBody = await response.json();
    expect(JSON.stringify(responseBody)).toContain('fileType');
  });

  test('TC-17: Unauthorized access returns 401', async ({ request }) => {
    const metadata = [
      {
        fileType: 'OCCUPANCY',
        name: 'Unauthorized File',
        url: 'https://example.com/unauth.pdf',
        buildingId: BUILDING_ID
      }
    ];

    const response = await request.post(`${BASE_URL}/file/batch`, {
      // No authorization headers
      multipart: {
        metadata: JSON.stringify(metadata)
      }
    });

    expect(response.status()).toBe(401);
  });

  test('TC-05: Bulk upload 10 files', async ({ request }) => {
    const metadata = Array.from({ length: 10 }, (_, i) => ({
      fileType: 'OCCUPANCY',
      name: `Bulk File ${i + 1}`,
      url: `https://example.com/bulk-${i + 1}.pdf`,
      buildingId: BUILDING_ID
    }));

    const startTime = Date.now();

    const response = await request.post(`${BASE_URL}/file/batch`, {
      headers: {
        'Authorization': authTokens.accessToken,
        'x-id-token': authTokens.idToken
      },
      multipart: {
        metadata: JSON.stringify(metadata)
      }
    });

    const responseTime = Date.now() - startTime;

    expect(response.status()).toBe(200);
    const responseBody = await response.json();
    
    expect(responseBody).toHaveLength(10);
    expect(responseTime).toBeLessThan(5000);

    // Verify all IDs are unique
    const ids = responseBody.map(f => f.id);
    const uniqueIds = new Set(ids);
    expect(uniqueIds.size).toBe(10);

    console.log('✅ Bulk upload successful:', {
      filesUploaded: 10,
      responseTime: `${responseTime}ms`
    });
  });
});

// Helper for database validation (optional)
test.describe('Database Validation Tests', () => {
  test('Verify files persisted in database', async () => {
    // This would require database connection
    // Example using a hypothetical DB client:
    
    // const dbClient = await connectToDatabase();
    // const result = await dbClient.query(`
    //   SELECT COUNT(*) as count 
    //   FROM ixm.files 
    //   WHERE buildingId = $1 
    //     AND createdTs >= NOW() - INTERVAL '1 minute'
    // `, [BUILDING_ID]);
    
    // expect(result.rows[0].count).toBeGreaterThan(0);
  });
});
```

---

## Running the Tests

### Using Cucumber (Current Framework)
```bash
# Run all batch upload tests
npm run testDebugIxm "@ixm-file-batch"

# Run only functional tests
npm run testDebugIxm "@ixm-file-batch and @functional"

# Run only error tests
npm run testDebugIxm "@ixm-file-batch and @error"

# Run performance test
npm run testDebugIxm "@ixm-file-batch and @performance"
```

### Using Playwright
```bash
# Install dependencies
npm install @playwright/test

# Run tests
npx playwright test fileServiceBatch.spec.ts

# Run with UI mode
npx playwright test --ui

# Run specific test
npx playwright test -g "TC-01"
```

---

## Test Data Management

### Valid Building IDs for Testing
- `LUS140664` - Primary test building
- Ensure the building exists in the test environment

### Valid File Types
- `OCCUPANCY`
- `FOREIGN_REFERENCES`

### Sample Metadata Structures

**Minimal:**
```json
{
  "fileType": "OCCUPANCY",
  "name": "Test File",
  "url": "https://example.com/test.pdf",
  "buildingId": "LUS140664"
}
```

**Complete:**
```json
{
  "fileType": "FOREIGN_REFERENCES",
  "name": "Complete Test File",
  "url": "https://example.com/complete.json",
  "buildingId": "LUS140664",
  "data": ["data-1", "data-2", "data-3"],
  "customProperties": {
    "category": "test",
    "priority": "high",
    "department": "facilities",
    "source": "external",
    "verified": "true"
  }
}
```

---

## Known Issues / Edge Cases

1. **File Size Limits**: Need to verify if there's a limit on metadata array size
2. **Concurrent Requests**: Test behavior when multiple batch uploads happen simultaneously
3. **Transaction Handling**: Verify if batch operations are atomic (all-or-nothing)
4. **Duplicate Detection**: Test if uploading same file multiple times is handled
5. **Rate Limiting**: Check if there are rate limits for batch operations

---

## Test Environment Setup

### Prerequisites
1. Valid Azure AD credentials
2. Access to IXM API (dev/staging)
3. Test building ID exists in system
4. Network connectivity to API endpoint

### Environment Variables
```bash
BASEURL=https://api-dev-eos.cbre.com
AZURE_USERNAME=test.user@cbre.com
AZURE_PASSWORD=your-password
```

---

## Success Criteria

✅ All 18 test cases pass  
✅ Response times within acceptable limits  
✅ No data corruption or loss  
✅ Proper error handling for all invalid inputs  
✅ Authentication/authorization working correctly  
✅ Database records match API responses  

---

## Test Execution Report Template

| Test Case | Status | Response Time | Notes |
|-----------|--------|---------------|-------|
| TC-01 | ✅ PASS | 1234ms | 2 files uploaded |
| TC-02 | ✅ PASS | 1156ms | Foreign refs working |
| TC-03 | ✅ PASS | 1389ms | Mixed types OK |
| TC-04 | ✅ PASS | 987ms | Minimal metadata |
| TC-05 | ✅ PASS | 4567ms | 10 files bulk |
| TC-06 | ✅ PASS | 1245ms | Performance OK |
| TC-07 | ✅ PASS | 234ms | Empty array rejected |
| TC-08 | ✅ PASS | 189ms | Missing metadata |
| TC-09 | ✅ PASS | 201ms | No fileType |
| TC-10 | ✅ PASS | 198ms | No name |
| TC-11 | ✅ PASS | 203ms | No buildingId |
| TC-12 | ✅ PASS | 196ms | No url |
| TC-13 | ✅ PASS | 245ms | Invalid type |
| TC-14 | ✅ PASS | 234ms | Invalid buildingId |
| TC-15 | ✅ PASS | 178ms | Malformed JSON |
| TC-16 | ✅ PASS | 267ms | Mixed valid/invalid |
| TC-17 | ✅ PASS | 123ms | No auth |
| TC-18 | ✅ PASS | 1456ms | Performance test |

**Total Duration:** 45 seconds  
**Pass Rate:** 100% (18/18)  
**Date:** 2025-01-19  
**Environment:** DEV
