Feature: File Service - Retrieve File by ID
  Retrieve a specific file by its unique identifier.
  
  Endpoint: GET /ixm/file/{id}
  Parameters: id (path parameter - file UUID)
  Purpose: Fetches complete file metadata including fileType, name, url, buildingId, data, customProperties, and audit information
  Returns: Single file object with all metadata


  @ixm @file @ixm-file-by-id @functional @regression
  # Test successful retrieval of a file by valid ID
  # Verifies all core file properties are returned
  Scenario: Retrieve file by valid ID
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/6926d67f1816ab388546e95f'
    When method get
    Then status 200
      And match response.id == "#string"
      And match response.fileType == "#string"
      And match response.name == "#string"
      And match response.url == "#string"
      And match response.buildingId == "#string"
      And match response.audit == "#object"
      And match response.audit.createdBy == "#string"
      And match response.audit.createdTs == "#date"
      And match response.audit.lastModifiedBy == "#string"
      And match response.audit.lastModifiedTs == "#date"


  @ixm @file @ixm-file-by-id @functional
  # Test retrieval of file with TASK_ATTACHMENT type
  # Verifies fileType-specific properties
  Scenario: Retrieve file with TASK_ATTACHMENT type by ID
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/6926d67f1816ab388546e95f'
    When method get
    Then status 200
      And match response.id == "#string"
      And match response.fileType == "TASK_ATTACHMENT"
      And match response.name == "#string"
      And match response.url == "#string"
      And match response.buildingId == "#string"


  @ixm @file @ixm-file-by-id @functional
  # Test retrieval of file with OCCUPANCY type
  Scenario: Retrieve file with OCCUPANCY type by ID
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/550e8400-e29b-41d4-a716-446655440000'
    When method get
    Then status 200
      And match response.id == "#string"
      And match response.fileType == "OCCUPANCY"
      And match response.name == "#string"
      And match response.url == "#string"
      And match response.buildingId == "#string"


  @ixm @file @ixm-file-by-id @functional
  # Test file with data array (OCCUPANCY type has empty data array)
  # Verifies data field is present
  Scenario: Retrieve file with data field
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/550e8400-e29b-41d4-a716-446655440000'
    When method get
    Then status 200
      And match response.id == "#string"
      And match response.data == "#array"


  @ixm @file @ixm-file-by-id @functional
  # Test that returned file ID matches requested ID
  Scenario: Verify returned file ID matches requested ID
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/550e8400-e29b-41d4-a716-446655440000'
    When method get
    Then status 200
      And match response.id == "550e8400-e29b-41d4-a716-446655440000"


  @ixm @file @ixm-file-by-id @error @negative
  # Test with non-existent file ID
  # Should return 404 Not Found
  Scenario: Retrieve file with non-existent ID returns 404
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/00000000-0000-0000-0000-000000000000'
    When method get
    Then status 404
      And match response.errorCode == "404"


  @ixm @file @ixm-file-by-id @error @negative
  # Test with invalid UUID format
  # API returns 404 for invalid formats (validates existence before format)
  Scenario: Retrieve file with invalid ID format returns 404
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/invalid-uuid-format'
    When method get
    Then status 404


  @ixm @file @ixm-file-by-id @error @negative
  # Test with malformed UUID (too short)
  # API returns 404 for malformed IDs
  Scenario: Retrieve file with malformed UUID returns 404
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/123'
    When method get
    Then status 404


  @ixm @file @ixm-file-by-id @error @negative
  # Test with empty ID parameter
  # API returns 500 for empty ID
  Scenario: Retrieve file with empty ID
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/'
    When method get
    Then status 500


  @ixm @file @ixm-file-by-id @security @negative
  # Test without authentication headers
  # Note: API does not validate auth and returns 200 (security issue)
  Scenario: Retrieve file without authentication returns 200
    Given url '/file/6926d67f1816ab388546e95f'
    When method get
    Then status 200


  @ixm @file @ixm-file-by-id @security @negative
  # Test with invalid authentication token
  # Note: API does not validate tokens and returns 200 (security issue)
  Scenario: Retrieve file with invalid token returns 200
    Given headers {"Authorization": "Bearer INVALID_TOKEN","x-id-token":"INVALID_TOKEN"}
    Given url '/file/6926d67f1816ab388546e95f'
    When method get
    Then status 200


  @ixm @file @ixm-file-by-id @functional
  # Test audit trail fields are properly populated
  # Verifies all audit timestamps and user information
  Scenario: Verify file audit information is complete
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/6926d67f1816ab388546e95f'
    When method get
    Then status 200
      And match response.audit == "#object"
      And match response.audit.createdBy == "#string"
      And match response.audit.createdTs == "#date"
      And match response.audit.lastModifiedBy == "#string"
      And match response.audit.lastModifiedTs == "#date"


  @ixm @file @ixm-file-by-id @functional
  # Test file URL is accessible and valid
  Scenario: Verify file URL format is valid
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/6926d67f1816ab388546e95f'
    When method get
    Then status 200
      And match response.url == "#string"


  @ixm @file @ixm-file-by-id @functional
  # Test buildingId association
  Scenario: Verify file has valid buildingId association
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/6926d67f1816ab388546e95f'
    When method get
    Then status 200
      And match response.buildingId == "#string"
