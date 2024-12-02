Feature: Location Service

  # Scenario to verify the successful retrieval of locations with complete data validation
  @ixm @ixmtest
  Scenario: Retrieve list of locations and validate response structure
    Given url '/location'
    When method get
    Then status 200
    And match response.meta.skip == 0
    And match response.meta.limit == 20
    And match response.data[0].id == "#notnull"
    And match response.data[0].countryCode == "#notnull"
    And match response.data[0].status == "#notnull"
    And match response.data[0].name == "#notnull"
    And match response.data[0].typeAlternateId == "#notnull"
    And match response.data[0].typeDescription == "#notnull"
    And match response.data[0].functionAlternateId == "#notnull"
    And match response.data[0].functionDescription == "#notnull"
    And match response.data[0].operatingStatusAlternateId == "#notnull"
    And match response.data[0].operatingStatusDescription == "#notnull"
    And match response.data[0].serviceStatus == "#boolean"
    And match response.data[0].timeZone == "#notnull"
    And match response.data[0].audit.createdBy == "#notnull"
    And match response.data[0].audit.createdTs == "#notnull"
    And match response.data[0].serviceAddress.type == "SERVICE_ADDRESS"
    And match response.data[0].serviceAddress.city == "#string"
    And match response.data[0].serviceAddress.country == "#string"
    And match response.data[0].serviceAddress.geoCoordinates == "#string"


  # Scenario to validate specific fields with known values
  @ixm
  Scenario: Validate specific location details in the response
    Given url '/location'
    When method get
    Then status 200
    And match response.data[0].id == "#string"
    And match response.data[0].countryCode == "#string"
    And match response.data[0].status == "#string"
    And match response.data[0].typeDescription == "#string"
    And match response.data[0].serviceStatus == "#boolean"
    And match response.data[0].timeZone == "#string"
    And match response.data[0].serviceAddress.city == "#string"
    And match response.data[0].audit.createdBy == "#string"

  # Scenario to validate that attributes array is handled correctly
  @ixm
  Scenario: Validate attributes array for locations with additional information
    Given url '/location'
    When method get
    Then status 200
    And match response.data[1].attributes == "#array"
    And match response.data[1].attributes[0].name == "#string"
    And match response.data[1].attributes[0].value == "#string"

  # Scenario to check locations with a parent reference
  @ixm
  Scenario: Verify parent location details for nested locations
    Given url '/location'
    When method get
    Then status 200
    And match response.data[1].parentId == "dafa397e-4e3a-4a0c-8aa3-1c3c17fcec90"
    And match response.data[1].parentName == "IXM Pilot - London"
    And match response.data[1].parentForeignReferences[0].source == "IXM"
    And match response.data[1].parentForeignReferences[0].name == "LOCATIONID"

  # Scenario to check the handling of locations with service status enabled or disabled
  @ixm
  Scenario: Validate locations with varying serviceStatus values
    Given url '/location'
    When method get
    Then status 200
    And match response.data[0].serviceStatus == "#boolean"
    And match response.data[2].serviceStatus == "#boolean"

  # Scenario to validate geoCoordinates for locations with specific coordinates
  @ixm
  Scenario: Verify geoCoordinates field in serviceAddress
    Given url '/location'
    When method get
    Then status 200
    And match response.data[1].serviceAddress.geoCoordinates == "POINT(51.515637 -0.147772)"
    #And match response.data[3].serviceAddress.geoCoordinates contains "POINT"

  # Scenario for boundary checks on pagination meta data
  @ixm @insprint
  Scenario Outline: Validate pagination meta information
    Given url '/location?skip=<skip>&limit=<limit>'
    When method get
    Then status 200
    And match response.meta.total == "#number"
    Then match response.meta.total > 0
    And match response.meta.skip == <skip>
    And match response.meta.limit == <limit>
    And match response.data.length == 10
    Then match response.meta.limit > 5
    Then match response.meta.limit < 200

    Examples:
      | skip | limit |
      | 0    | 10    |

  # Scenario to validate that serviceAddress has required fields
  @ixm
  Scenario: Verify serviceAddress fields consistency
    Given url '/location'
    When method get
    Then status 200
    And match each response.data.serviceAddress.address1 == "#string"
    And match each response.data.serviceAddress.city == "#string"
    And match each response.data.serviceAddress.country == "#string"

  # Scenario to test retrieval of locations that do not exist
  @ixm
  Scenario: Verify 404 response for non-existent location
    Given url '/location/non-existent-id'
    When method get
    Then status 404
    And match response.errorCode == "#string"
    And match response.message == "#string"
    And match response.httpStatus == "NOT_FOUND"