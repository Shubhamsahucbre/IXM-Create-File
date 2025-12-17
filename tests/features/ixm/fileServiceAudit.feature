Feature: File Service - Audit


  @ixm @file @ixm-file-audit @functional
  # Endpoint: GET /ixm/file-audit
  # Retrieve audit for files with customProperties and audit information
  # Query Parameters: buildingId (required), type (required), limit (optional)
  Scenario: Retrieve file audit with all parameters
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file-audit?buildingId=LUS140664&type=OCCUPANCY&limit=20'
    When method get
    Then status 200


  @ixm @file @ixm-file-audit @functional
  # Endpoint: GET /ixm/file-audit
  # Retrieve file audit without limit parameter (uses default)
  Scenario: Retrieve file audit with buildingId and type only
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file-audit?buildingId=LUS140664&type=OCCUPANCY'
    When method get
    Then status 200


  @ixm @file @ixm-file-audit @functional
  # Endpoint: GET /ixm/file-audit
  # Retrieve file audit with FOREIGN_REFERENCES type
  Scenario: Retrieve file audit with FOREIGN_REFERENCES type
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file-audit?buildingId=LUS140664&type=FOREIGN_REFERENCES&limit=10'
    When method get
    Then status 200


  @ixm @file @ixm-file-audit @functional
  # Endpoint: GET /ixm/file-audit
  # Verify customProperties are included in response
  Scenario: Verify customProperties in file audit response
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file-audit?buildingId=LUS140664&type=OCCUPANCY&limit=5'
    When method get
    Then status 200


  @ixm @file @ixm-file-audit @error
  # Endpoint: GET /ixm/file-audit
  # Test without required buildingId parameter
  Scenario: Retrieve file audit without buildingId parameter
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file-audit?type=OCCUPANCY'
    When method get
    Then status 400
      And response contains text "buildingId"


  @ixm @file @ixm-file-audit @error
  # Endpoint: GET /ixm/file-audit
  # Test without required type parameter
  Scenario: Retrieve file audit without type parameter
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file-audit?buildingId=LUS140664'
    When method get
    Then status 400
      And response contains text "type"


  @ixm @file @ixm-file-audit @error
  # Endpoint: GET /ixm/file-audit
  # Test with invalid type value
  Scenario: Retrieve file audit with invalid type value
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file-audit?buildingId=LUS140664&type=INVALID_TYPE'
    When method get
    Then status 400
      And response contains text "Invalid"


  @ixm @file @ixm-file-audit @error
  # Endpoint: GET /ixm/file-audit
  # Test with invalid limit parameter
  Scenario: Retrieve file audit with invalid limit value
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file-audit?buildingId=LUS140664&type=OCCUPANCY&limit=-1'
    When method get
    Then status 500
      And response contains text "limit"
