Feature: Validate /location-details Endpoint

  @ixm @ixm-476 @functional
  Scenario Outline: Validate metadata fields in response
    Given url '/location-details?buildingId=<buildingId>'
    When method get
    Then status 200
      And match response.meta.total == "#number"
      And match response.meta.skip == "#number"

    Examples:
      | buildingId |
      | LUS140664  |
      | LUS140719  |

  @ixm @ixm-476 @functional
  Scenario: Validate response for missing buildingId
    Given url '/location-details'
    When method get
    Then status 400
      And match response.errorCode == "#string"


  # Scenarios for building IDs returning a full response
  @ixm @ixm-476 @locationDetailsFullResponse
  Scenario Outline: Validate location-details response structure for full dataset
    Given url '/location-details?buildingId=<buildingId>'
    When method get
    Then status 200
      And match response.meta.total == "#number"
      And match response.meta.skip == 0
      And match response.data[0].id == "#string"
      And match response.data[0].buildingId == "<buildingId>"
      And match response.data[0].foreignReferences[0].source == "#string"
      And match response.data[0].audit.createdBy == "#string"
    Examples:
      | buildingId |
      | LUS140664  |

  # Scenarios for building IDs returning an empty response
  @ixm @ixm-476 @locationDetailsEmptyResponse
  Scenario Outline: Validate location-details response structure for empty dataset
    Given url '/location-details?buildingId=<buildingId>'
    When method get
    Then status 200
      And match response.meta.total == 0
      And match response.data == "#array"
    Examples:
      | buildingId |
      | LUS140719  |


  # Scenario to validate response for missing or invalid buildingId
  @ixm @ixm-476 @error
  Scenario: Validate 400 error for missing buildingId parameter
    Given url '/location-details'
    When method get
    Then status 400

  @ixm @ixm-476 @error
  Scenario: Validate error response for invalid buildingId
    Given url '/location-details?buildingId=INVALID_ID'
    When method get
    Then status 404
      And match response.errorCode == "#string"
      And match response.i18nMessage == "#string"

  # Scenario for validating metadata with empty data sets
  @ixm @ixm-476 @emptyResponse
  Scenario: Validate metadata for empty dataset
    Given url '/location-details?buildingId=LUS140719'
    When method get
    Then status 200
      And match response.meta.total == 0
      And match response.data == "#array"

  # Scenario to validate foreignReferences for multiple entries
  @ixm @ixm-476 @foreignReferences
  Scenario: Validate foreignReferences structure for full dataset
    Given url '/location-details?buildingId=LUS140664'
    When method get
    Then status 200
      And match response.data[0].foreignReferences[0].source == "#string"
      And match response.data[0].foreignReferences[0].reference == "#string"

  # Scenario to validate providerTenants for multiple entries
  @ixm @ixm-476 @providerTenants
  Scenario: Validate providerTenants structure for full dataset
    Given url '/location-details?buildingId=LUS140664'
    When method get
    Then status 200
      And match response.data[0].providerTenants[0].name == "#string"
      And match response.data[0].providerTenants[0].providerId == "#string"

@ixm @ixm-476 @crossFunctional
  Scenario Outline: Validate consistency between /location and /location-details
    Given url '/location'
    When method get
    Then status 200
      And match response.data[<index>].id == "<locationId>"

    Given def bldgId = response.data[<index>].buildingId
    Given url '/location-details' with query parameters { "buildingId": "$bldgId" , "region": "US"}

    When method get
    Then status 200
      And match response.data == "#array"
      And match response.data[0].foreignReferences[0].source == "#string"

    Examples:
      | index | locationId |
      | 0     | LUS140664  |