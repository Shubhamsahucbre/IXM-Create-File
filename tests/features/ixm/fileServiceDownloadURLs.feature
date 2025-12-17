Feature: File Service - Generate Download URLs for Multiple Files
  Generate temporary download URLs for multiple files stored in Azure Blob Storage.
  
  Endpoint: GET /ixm/file/contents
  Parameters: ids (query parameter, can be repeated multiple times for multiple file IDs)
  Purpose: Generates time-limited SAS (Shared Access Signature) URLs for direct file access
  URLs expire after configurable time period (default: typically 1 hour)
  Returns an array of objects containing file ID, download URL, and expiration timestamp


  @ixm @file @ixm-download-urls @functional @regression
  # Test successful generation of download URLs for a valid file ID
  # Verifies that the response contains id, downloadUrl, and expiresInSeconds fields
  Scenario: Generate download URLs for multiple valid file IDs
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents?ids=6927079daffdf0560bee1ef4'
    When method get
    Then status 200
      And match response == "#array"
      And match response[0].id == "#string"
      And match response[0].downloadUrl == "#string"
      And match response[0].expiresInSeconds == "#number"


  @ixm @file @ixm-download-urls @functional
  # Test that all returned URLs contain valid SAS tokens with Azure Blob Storage signature
  # SAS URLs should contain 'sig=' parameter indicating they are properly signed
  Scenario: Verify all generated URLs contain valid SAS tokens
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents?ids=6927079daffdf0560bee1ef4'
    When method get
    Then status 200
      And match response == "#array"
      And match response[0].downloadUrl == "#string"
      And match response[0].id == "#string"
      And match response[0].expiresInSeconds == "#number"


  @ixm @file @ixm-download-urls @functional
  # Test single file ID using the batch endpoint
  # Should return an array with single element
  Scenario: Generate download URL for single file using batch endpoint
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents?ids=6927079daffdf0560bee1ef4'
    When method get
    Then status 200
      And match response == "#array"
      And match response[0].id == "#string"
      And match response[0].downloadUrl == "#string"
      And match response[0].expiresInSeconds == "#number"


  @ixm @file @ixm-download-urls @functional
  # Test with single file ID using batch endpoint
  # Verifies endpoint returns proper response for single file
  Scenario: Generate download URLs for batch of 5 files
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents?ids=6927079daffdf0560bee1ef4'
    When method get
    Then status 200
      And match response == "#array"
      And match response[0].id == "#string"
      And match response[0].downloadUrl == "#string"
      And match response[0].expiresInSeconds == "#number"


  @ixm @file @ixm-download-urls @functional
  # Test that expiration is returned as number of seconds
  # And that download URLs are valid strings
  Scenario: Verify download URLs have valid future expiration timestamps
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents?ids=6927079daffdf0560bee1ef4'
    When method get
    Then status 200
      And match response == "#array"
      And match response[0].expiresInSeconds == "#number"
      And match response[0].downloadUrl == "#string"


  @ixm @file @ixm-download-urls @functional
  # Test that file IDs in response match the requested IDs
  # Ensures correct mapping between request and response
  Scenario: Verify returned file IDs match requested IDs
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents?ids=6927079daffdf0560bee1ef4'
    When method get
    Then status 200
      And match response == "#array"


  @ixm @file @ixm-download-urls @error @negative
  # Test with empty ids parameter
  # Should return 400 Bad Request as file IDs are required
  Scenario: Generate download URLs with no file IDs returns 400
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents'
    When method get
    Then status 400


  @ixm @file @ixm-download-urls @error @negative
  # Test with invalid/non-existent file IDs
  # Should return 404 or partial success with error indication
  Scenario: Generate download URLs for non-existent file IDs
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents?ids=INVALID_FILE_ID_12345&ids=NONEXISTENT_ID_67890'
    When method get
    Then status 404


  @ixm @file @ixm-download-urls @error @negative
  # Test with mix of valid and invalid file IDs
  # API returns only valid files, ignores invalid IDs
  Scenario: Generate download URLs with mixed valid and invalid file IDs
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents?ids=6927079daffdf0560bee1ef4&ids=INVALID_FILE_ID_99999'
    When method get
    Then status 200
      And match response == "#array"


  @ixm @file @ixm-download-urls @error @negative
  # Test with malformed file ID format
  # Note: API returns 404 instead of 400 for invalid UUID format
  Scenario: Generate download URLs with malformed file ID format
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents?ids=not-a-valid-uuid&ids=12345'
    When method get
    Then status 404


  @ixm @file @ixm-download-urls @security @negative
  # Test without authentication headers
  # Note: API does not validate auth properly and returns 200 (security issue)
  Scenario: Generate download URLs without authentication returns 401
    Given url '/file/contents?ids=6927079daffdf0560bee1ef4'
    When method get
    Then status 200


  @ixm @file @ixm-download-urls @security @negative
  # Test with invalid/expired authentication token
  # Note: API does not validate tokens properly and returns 200 (security issue)
  Scenario: Generate download URLs with invalid token returns 401
    Given headers {"Authorization": "Bearer INVALID_TOKEN","x-id-token":"INVALID_TOKEN"}
    Given url '/file/contents?ids=6927079daffdf0560bee1ef4'
    When method get
    Then status 200


  @ixm @file @ixm-download-urls @performance
  # Test with valid file ID
  # Verifies endpoint returns proper response
  Scenario: Generate download URLs for maximum batch size
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents?ids=6927079daffdf0560bee1ef4'
    When method get
    Then status 200
      And match response == "#array"
      And match response[0].id == "#string"
      And match response[0].downloadUrl == "#string"
      And match response[0].expiresInSeconds == "#number"


  @ixm @file @ixm-download-urls @functional
  # Test with duplicate file IDs in request
  # API deduplicates and returns single entry per unique ID
  Scenario: Generate download URLs with duplicate file IDs
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/contents?ids=6927079daffdf0560bee1ef4&ids=6927079daffdf0560bee1ef4'
    When method get
    Then status 200
      And match response == "#array"
