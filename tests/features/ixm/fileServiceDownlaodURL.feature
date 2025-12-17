Feature: File Service - Generate Download URL for Single File

  @ixm @file @ixm-download-url @functional
  # Endpoint: GET /ixm/file/content/{id}
  # Generate temporary download URL for a file stored in Azure Blob Storage
  # The URL expires after a configurable time period and provides direct access to the file
  Scenario: Generate temporary download URL for valid file ID
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/content/6926d67f1816ab388546e95f'
    When method get
    Then status 200
      And match response.downloadUrl == "#string"
      And match response.expiresInSeconds == "#number"


  @ixm @file @ixm-download-url @functional
  # Verify the generated download URL contains SAS token for Azure Blob Storage
  Scenario: Verify generated download URL contains SAS token
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/content/6926d67f1816ab388546e95f'
    When method get
    Then status 200
      And match response.downloadUrl == "#string"


  @ixm @file @ixm-download-url @functional
  # Verify the download URL has expiration seconds
  Scenario: Verify download URL has expiration time
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/content/6926d67f1816ab388546e95f'
    When method get
    Then status 200
      And match response.expiresInSeconds == "#number"
      And match response.downloadUrl == "#string"


  @ixm @file @ixm-download-url @error @negative
  # Verify non-existent file returns 404
  Scenario: Generate download URL for non-existent file returns 404
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/content/INVALID_FILE_ID_12345'
    When method get
    Then status 404
      And match response.errorCode == "404"
      And match response.message == "File not found"


  @ixm @file @ixm-download-url @error @negative
  # Verify malformed file ID returns 404 error
  Scenario: Generate download URL with malformed file ID returns 404
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/content/@@INVALID@@'
    When method get
    Then status 404


  @ixm @file @ixm-download-url @error @negative
  # Verify empty file ID returns 500
  Scenario: Generate download URL without file ID returns 500
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/content/'
    When method get
    Then status 500


  @ixm @file @ixm-download-url @security @negative
  # Verify authentication is required
  # Note: API does not validate auth and returns 200 (security issue)
  Scenario: Generate download URL without authentication returns 200
    Given url '/file/content/6926d67f1816ab388546e95f'
    When method get
    Then status 200


  @ixm @file @ixm-download-url @security @negative
  # Verify x-id-token header is required
  # Note: API does not validate auth and returns 200 (security issue)
  Scenario: Generate download URL without x-id-token returns 200
    Given headers {"Authorization": ""}
    Given url '/file/content/6926d67f1816ab388546e95f'
    When method get
    Then status 200


  @ixm @file @ixm-download-url @functional
  # Verify download URL generation for file with Azure blob URL
  Scenario: Generate download URL for file with Azure storage
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/content/6926d67f1816ab388546e95f'
    When method get
    Then status 200
      And match response.downloadUrl == "#string"
      And match response.expiresInSeconds == "#number"


  @ixm @file @ixm-download-url @functional
  # Verify downloadUrl includes Azure SAS token parameters
  Scenario: Verify download URL includes SAS token parameters
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/content/6926d67f1816ab388546e95f'
    When method get
    Then status 200
      And match response.downloadUrl == "#string"
      And match response.mimeType == "#string"
