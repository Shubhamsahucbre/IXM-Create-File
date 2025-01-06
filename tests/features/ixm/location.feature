Feature: Location Service

  # Scenario to verify the successful retrieval of locations with complete data validation
  @ixm @ixmtest @insprint @test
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
  @ixm @insprint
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
  @ixm @insprint
  Scenario: Validate attributes array for locations with additional information
    Given url '/location'
    When method get
    Then status 200
      And match response.data[1].attributes == "#array"
  # And match response.data[1].attributes[0].name == "#string"
  # And match response.data[1].attributes[0].value == "#string"

  # Scenario to check locations with a parent reference
  @ixm @insprint
  Scenario: Verify parent location details for nested locations
    Given url '/location'
    When method get
    Then status 200
      And match response.data[1].parentId == "#string"
      And match response.data[1].parentName == "#string"
      And match response.data[1].parentForeignReferences[0].source == "#string"
      And match response.data[1].parentForeignReferences[0].name == "#string"

  # Scenario to check the handling of locations with service status enabled or disabled
  @ixm @insprint
  Scenario: Validate locations with varying serviceStatus values
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].serviceStatus == "#boolean"
      And match response.data[2].serviceStatus == "#boolean"

  # Scenario to validate geoCoordinates for locations with specific coordinates
  @ixm @insprint
  Scenario: Verify geoCoordinates field in serviceAddress
    Given url '/location'
    When method get
    Then status 200
      And match response.data[1].serviceAddress.geoCoordinates == "#string"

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
  @ixm @insprint
  Scenario: Verify serviceAddress fields consistency
    Given url '/location'
    When method get
    Then status 200
      And match each response.data.serviceAddress.address1 == "#string"
      And match each response.data.serviceAddress.city == "#string"
      And match each response.data.serviceAddress.country == "#string"

  # Scenario to test retrieval of locations that do not exist
  @ixm @insprint
  Scenario: Verify 404 response for non-existent location
    Given url '/location/non-existent-id'
    When method get
    Then status 404
      And match response.errorCode == "#string"
      And match response.message == "#string"
      And match response.httpStatus == "NOT_FOUND"


  # Scenario to validate high limit handling
  @ixm @ixm-378
  Scenario: Validate high limit handling
    Given url '/location?limit=1000'
    When method get
    Then status 200
      And match response.meta.limit == 1000
      And match response.data.length <= 1000

  # Scenario to validate filtering based on status
  @ixm @ixm-378
  Scenario: Validate filtering based on status
    Given url '/location?status=ACTIVE'
    When method get
    Then status 200
      And match response.data[1].status == "#string"



  # Scenario to validate filtering by countryCode
  @ixm @ixm-378
  Scenario: Validate filtering by countryCode
    Given url '/location?countryCode=US'
    When method get
    Then status 200
      And match response.data[1].countryCode == 'US'

  # Scenario to validate filtering by operatingStatus
  @ixm @ixm-378
  Scenario: Validate filtering by operatingStatus
    Given url '/location?operatingStatus=INSERVICE'
    When method get
    Then status 200
      And match response.data[1].operatingStatusAlternateId == 'INSERVICE'

  # Scenario to validate complex filtering with multiple criteria
  # @ixm @ixm-378
  # Scenario: Validate filtering with multiple criteria
  #   Given url '/location?status=ACTIVE&countryCode=GB&operatingStatus=INSERVICE'
  #   When method get
  #   Then status 200
  #   And match response.data[1].status == 'ACTIVE'
  #   And match response.data[1].countryCode == 'GB'
  #   And match response.data[1].operatingStatusAlternateId == 'INSERVICE'

  # Scenario to validate high values for pagination limit
  @ixm @ixm-378
  Scenario: Validate high pagination limit
    Given url '/location?limit=1000'
    When method get
    Then status 200
      And match response.meta.limit == 1000
      And match response.data.length <= 1000

  # Scenario to validate low values for pagination skip
  @ixm @ixm-378
  Scenario: Validate low pagination skip
    Given url '/location?skip=0&limit=10'
    When method get
    Then status 200
      And match response.meta.skip == 0
      And match response.meta.limit == 10


  # # Scenario to validate 400 error for invalid pagination parameters
  # @ixm @ixm-378 @edgeCase
  # Scenario: Validate error for invalid pagination parameters
  #   Given url '/location?skip=-1&limit=abc'
  #   When method get
  #   Then status 400
  #   And match response.errorCode == "#string"
  #   And match response.message == "#string"

  # # Scenario to validate 400 error for unsupported query parameters
  # @ixm @ixm-378 @edgeCase
  # Scenario: Validate error for unsupported query parameters
  #   Given url '/location?unsupportedParam=value'
  #   When method get
  #   Then status 400
  #   And match response.errorCode == "#string"
  #   And match response.message == "#string"

  # # Scenario to validate 400 error for missing required parameters
  # @ixm @ixm-378 @edgeCase
  # Scenario: Validate error for missing required parameters
  #   Given url '/location?limit='
  #   When method get
  #   Then status 400
  #   And match response.errorCode == "#string"
  #   And match response.message == "#string"

  # Scenario to ensure integrity of parentForeignReferences
  @ixm @ixm-378
  Scenario: Validate parentForeignReferences integrity
    Given url '/location'
    When method get
    Then status 200
      And match response.data[1].parentForeignReferences[0].source == "#string"
      And match response.data[1].parentForeignReferences[0].reference == "#string"

  # Scenario to check consistency in functionAlternateId and functionDescription
  @ixm @ixm-378
  Scenario: Validate functionAlternateId and functionDescription consistency
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].functionAlternateId == "#string"
      And match response.data[0].functionDescription == "#string"

  # Scenario to ensure serviceAddress consistency across locations
  @ixm @ixm-378
  Scenario: Validate serviceAddress consistency
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].serviceAddress.geoCoordinates == "#string"
      And match response.data[0].serviceAddress.type == "SERVICE_ADDRESS"

  # Scenario to validate integrity of attributes values
  @ixm @ixm-378
  Scenario: Validate attributes integrity
    Given url '/location'
    When method get
    Then status 200
  # And match response.data[1].attributes[0].name == "#string"
  # And match response.data[1].attributes[0].value == "#string"

  # Scenario to validate large dataset retrieval
  @ixm @ixm-378
  Scenario: Validate large dataset retrieval
    Given url '/location?limit=10000'
    When method get
    Then status 200
      And match response.meta.total > 0
      And match response.data.length <= 10000


  # Scenario to validate pagination with boundary values
  @ixm @ixm-378
  Scenario: Validate pagination boundary values
    Given url '/location?skip=0&limit=1'
    When method get
    Then status 200
      And match response.meta.skip == 0
      And match response.meta.limit == 1
      And match response.data.length == 1


  # Validate optional fields handling
  @ixm @ixm-378
  Scenario: Validate optional fields handling
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].serviceAddress.address1 == "#string"

  # Validate filtering by status
  @ixm @ixm-378
  Scenario: Validate filtering based on status
    Given url '/location?status=ACTIVE'
    When method get
    Then status 200
      And match response.data[0].status == "ACTIVE"

  # Validate filtering by countryCode
  @ixm @ixm-378
  Scenario: Validate filtering by countryCode
    Given url '/location?countryCode=GB'
    When method get
    Then status 200
      And match response.data[0].countryCode == "#string"

  # Validate filtering by operatingStatus
  @ixm @ixm-378
  Scenario: Validate filtering by operatingStatus
    Given url '/location?operatingStatus=INSERVICE'
    When method get
    Then status 200
      And match response.data[0].operatingStatusAlternateId == "INSERVICE"

  # Validate filtering with multiple criteria
  @ixm @ixm-378
  Scenario: Validate filtering with multiple criteria
    Given url '/location?status=ACTIVE&countryCode=GB&operatingStatus=INSERVICE'
    When method get
    Then status 200
      And match response.data[0].status == "#string"
      And match response.data[0].countryCode == "#string"
      And match response.data[0].operatingStatusAlternateId == "#string"

  # Validate null values in response
  @ixm @ixm-378
  Scenario: Validate null values in response
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].serviceAddress.address1 == "#string"

  # # Validate retrieval of inactive status records
  # @ixm @ixm-378 @edgeCase
  # Scenario: Validate retrieval of inactive status records
  #   Given url '/location?status=INACTIVE'
  #   When method get
  #   Then status 200
  #   And match response.data[0].status == "INACTIVE"

  # Validate serviceAddress consistency
  @ixm @ixm-378
  Scenario: Validate serviceAddress consistency
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].serviceAddress.geoCoordinates == "#string"
      And match response.data[0].serviceAddress.type == "SERVICE_ADDRESS"

  # Validate complex nested filters
  @ixm @ixm-378
  Scenario: Validate complex nested filters
    Given url '/location?countryCode=GB&status=ACTIVE&operatingStatus=INSERVICE'
    When method get
    Then status 200
      And match response.data[0].countryCode == "#string"
      And match response.data[0].status == "#string"
      And match response.data[0].operatingStatusAlternateId == "#string"