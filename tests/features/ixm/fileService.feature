Feature: File Service


  @file @toDebug
  # Endpoint: GET /ixm/file
  # This endpoint retrieves files/notes associated with the specified subject
  # Query Parameters: buildingId (required), type (required), skip, limit
  # Valid type values: OCCUPANCY, FOREIGN_REFERENCES
  Scenario: Retrieve a note associated with the specified subject
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file?buildingId=LUS140664&type=OCCUPANCY'
    When method get
    Then status 200
      And match response ==
      """
      {
        "meta": "#object",
        "data": "#array"
      }
      """
      And match response.meta.total == "#number"
      And match response.meta.skip == "#number"
      And match response.meta.limit == "#number"
      And match response.data == "#array"


  @ixm @file @ixm-file @error
  # Endpoint: GET /ixm/file
  # Test with buildingId but missing required type parameter
  Scenario: Retrieve files without required type parameter
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file?buildingId=LUS140664&skip=0&limit=20'
    When method get
    Then status 400
      And match response.errorCode == "400"
      And match response.message == "The type parameter is required"


  @ixm @file @ixm-file @error
  # Endpoint: GET /ixm/file
  # Test type parameter is required even with buildingId
  Scenario: Retrieve files without type parameter
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file?buildingId=LUS140664'
    When method get
    Then status 400
      And match response.errorCode == "400"
      And match response.message == "The type parameter is required"


  @ixm @file @ixm-file @error
  # Endpoint: GET /ixm/file
  # Test without required buildingId parameter
  Scenario: Retrieve files without buildingId parameter
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file'
    When method get
    Then status 400
      And match response.errorCode == "400"
      And match response.message == "The buildingId parameter is required"


  @ixm @file @ixm-file @error
  # Endpoint: GET /ixm/file
  # Test with invalid type value
  Scenario: Retrieve files with invalid type
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file?buildingId=LUS140664&type=INVALID_TYPE'
    When method get
    Then status 400
      And match response.errorCode == "400"
      And response contains text "Invalid type"
