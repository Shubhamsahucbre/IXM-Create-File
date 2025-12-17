Feature: File Service - Create/Upsert File


  @ixm @file @ixm-file @createFile @functional
  # Endpoint: POST /ixm/file
  # Upsert file for Either Occupancy or Foreign References
  # Supports application/json content type with file metadata
  Scenario: Create file with OCCUPANCY type using JSON payload
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file'
    Given request
      """
      {
        "fileType": "OCCUPANCY",
        "name": "Test Occupancy File",
        "url": "https://example.com/test-file.pdf",
        "buildingId": "LUS140664",
        "data": ["occupancy-data-1", "occupancy-data-2"],
        "customProperties": {
          "category": "occupancy",
          "department": "facilities",
          "priority": "high"
        }
      }
      """
    When method post
    Then status 200
      And match response.id == "#string"
      And match response.fileType == "OCCUPANCY"
      And match response.name == "Test Occupancy File"
      And match response.url == "https://example.com/test-file.pdf"
      And match response.buildingId == "LUS140664"
      And match response.customProperties == "#object"
      And match response.customProperties.category == "occupancy"
      And match response.customProperties.department == "facilities"
      And match response.customProperties.priority == "high"
      And match response.audit.createdBy == "#string"
      And match response.audit.createdTs == "#date"
      And match response.audit.lastModifiedBy == "#string"
      And match response.audit.lastModifiedTs == "#date"


  @ixm @file @ixm-file @createFile @functional
  # Endpoint: POST /ixm/file
  # Upsert file with Foreign References type
  Scenario: Create file with FOREIGN_REFERENCES type
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file'
    Given request
      """
      {
        "fileType": "FOREIGN_REFERENCES",
        "name": "Test Foreign Reference File",
        "url": "https://example.com/foreign-ref.json",
        "buildingId": "LUS140664",
        "data": ["reference-1", "reference-2", "reference-3"],
        "customProperties": {
          "source": "external",
          "verified": "true"
        }
      }
      """
    When method post
    Then status 200
      And match response.id == "#string"
      And match response.fileType == "FOREIGN_REFERENCES"
      And match response.name == "Test Foreign Reference File"
      And match response.buildingId == "LUS140664"
      And match response.url == "https://example.com/foreign-ref.json"
      And match response.customProperties == "#object"
      And match response.customProperties.source == "external"
      And match response.customProperties.verified == "true"
      And match response.audit.createdBy == "#string"
      And match response.audit.createdTs == "#date"
      And match response.audit.lastModifiedBy == "#string"
      And match response.audit.lastModifiedTs == "#date"


  @ixm @file @ixm-file @createFile @functional
  # Endpoint: POST /ixm/file
  # Update existing file using upsert with id
  Scenario: Upsert existing file with id
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file'
    Given request
      """
      {
        "id": "550e8400-e29b-41d4-a716-446655440000",
        "fileType": "OCCUPANCY",
        "name": "Updated Occupancy File",
        "url": "https://example.com/updated-file.pdf",
        "buildingId": "LUS140664",
        "data": ["updated-data"]
      }
      """
    When method post
    Then status 200
      And match response.id == "550e8400-e29b-41d4-a716-446655440000"
      And match response.fileType == "OCCUPANCY"
      And match response.name == "Updated Occupancy File"
      And match response.url == "https://example.com/updated-file.pdf"
      And match response.buildingId == "LUS140664"
      And match response.audit.createdBy == "#string"
      And match response.audit.createdTs == "#date"
      And match response.audit.lastModifiedBy == "#string"
      And match response.audit.lastModifiedTs == "#date"


  @ixm @file @ixm-file @createFile @error
  # Endpoint: POST /ixm/file
  # Test missing required fileType (API accepts without validation)
  Scenario: Create file without required fileType
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file'
    Given request
      """
      {
        "name": "Test File",
        "buildingId": "LUS140664"
      }
      """
    When method post
    Then status 200
      And match response.id == "#string"
      And match response.fileType == "#null"
      And match response.name == "Test File"
      And match response.buildingId == "LUS140664"
      And match response.audit.createdBy == "#string"
      And match response.audit.createdTs == "#date"


  @ixm @file @ixm-file @createFile @error
  # Endpoint: POST /ixm/file
  # Test missing required buildingId (returns 404)
  Scenario: Create file without required buildingId
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file'
    Given request
      """
      {
        "fileType": "OCCUPANCY",
        "name": "Test File"
      }
      """
    When method post
    Then status 404
      And match response.errorCode == "404"
      And match response.httpStatus == "NOT_FOUND"
      And match response.message == "#string"


  @ixm @file @ixm-file @createFile @error
  # Endpoint: POST /ixm/file
  # Test invalid fileType value
  Scenario: Create file with invalid fileType
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file'
    Given request
      """
      {
        "fileType": "INVALID_TYPE",
        "name": "Test File",
        "buildingId": "LUS140664"
      }
      """
    When method post
    Then status 500
      And match response.errorCode == "500"
      And match response.httpStatus == "INTERNAL_SERVER_ERROR"
      And response contains text "Failed to read HTTP message"
