Feature: Validate /location/{locationId} Endpoint

  # Scenario to validate the response status for the endpoint
  @ixm @ixm-380 @location @status
  Scenario Outline: Validate response status for a valid location ID
    Given url '/location/<locationId>'
    When method get
    Then status 200

    Examples:
      | locationId    |
      | LUS110623     |

  # Scenario to validate the response structure
  @ixm @ixm-380 @location @structure
  Scenario Outline: Validate response structure
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.id == "<locationId>"
    And match response.name == "#string"
    And match response.statusAlternateId == "#string"
    And match response.typeAlternateId == "#string"
    And match response.timeZone == "#string"
    And match response.audit.createdBy == "#string"
    And match response.audit.createdTs == "#string"

    Examples:
      | locationId    |
      | LUS110623     |

  # Scenario to validate service address fields
  @ixm @ixm-380 @location @serviceAddress
  Scenario Outline: Validate service address fields
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.serviceAddress.address1 == "#string"
    And match response.serviceAddress.city == "#string"
    And match response.serviceAddress.region == "#string"
    And match response.serviceAddress.geoCoordinates == "#string"
    And match response.serviceAddress.postalCode == "#string"

    Examples:
      | locationId    |
      | LUS110623     |
      

  # Scenario to validate attributes array
  @ixm @ixm-380 @location @attributes
  Scenario Outline: Validate attributes array
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.attributes == "#array"
    And match response.attributes[0].name == "#string"
    And match response.attributes[0].value == "#string"
    And match response.attributes[1].classStructureName == "#string"

    Examples:
      | locationId    |
      | LUS110623     |
      

  # Scenario to validate parent details
  @ixm @ixm-380 @location @parent
  Scenario Outline: Validate parent details
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.parentId == "#string"
    And match response.parentName == "#string"
    And match response.parentForeignReferences[0].source == "#string"
    And match response.parentForeignReferences[0].reference == "#string"

    Examples:
      | locationId    |
      | LUS110623     |
      

  # Scenario to validate operating and service status
  @ixm @ixm-380 @location @status
  Scenario Outline: Validate operating and service status
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.operatingStatusAlternateId == "#string"
    And match response.serviceStatus == "#boolean"

    Examples:
      | locationId    |
      | LUS110623     |
      

  # Scenario to validate audit details
  @ixm @ixm-380 @location @audit
  Scenario Outline: Validate audit details
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.audit.createdBy == "#string"
    And match response.audit.createdTs == "#string"
    And match response.audit.lastModifiedBy == "#string"
    And match response.audit.lastModifiedTs == "#string"

    Examples:
      | locationId    |
      | LUS110623     |
      

  # Scenario to validate parent foreign references
  @ixm @ixm-380 @location @foreignReferences
  Scenario Outline: Validate parent foreign references
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.parentForeignReferences[1].source == "#string"
    And match response.parentForeignReferences[1].name == "#string"
    And match response.parentForeignReferences[1].reference == "#string"

    Examples:
      | locationId    |
      | LUS110623     |
      

  # Scenario to validate attributes for specific values
  @ixm @ixm-380 @location @attributes
  Scenario Outline: Validate specific attribute values
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.attributes[0].alternateId == "DATEOPENED"
    And match response.attributes[0].value == "#string"
    And match response.attributes[2].alternateId == "PRODUCT_TYPE"
    And match response.attributes[2].value == "BNK"

    Examples:
      | locationId    |
      | LUS110623     |
      

  # Scenario to validate service address consistency
  @ixm @ixm-380 @location @serviceAddress
  Scenario Outline: Validate service address consistency
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.serviceAddress.type == "SERVICE_ADDRESS"
    And match response.serviceAddress.country == "US"
    And match response.serviceAddress.region == "#string"

    Examples:
      | locationId    |
      | LUS110623     |

  # Scenario to validate response structure for a different location ID
  @ixm @ixm-380 @location @responseStructure
  Scenario Outline: Validate response structure for a given location ID
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.id == "<locationId>"
    And match response.name == "#string"
    And match response.countryCode == "#string"
    And match response.statusAlternateId == "#string"
    And match response.typeAlternateId == "#string"
    And match response.functionAlternateId == "#string"
    And match response.operatingStatusAlternateId == "#string"
    And match response.serviceStatus == "#boolean"
    And match response.timeZone == "#string"

    Examples:
      | locationId  |
      | LGB109185   |

  # Scenario to validate service address for a given location ID
  @ixm @ixm-380 @location @serviceAddress
  Scenario Outline: Validate service address for a given location ID
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.serviceAddress.type == "SERVICE_ADDRESS"
    And match response.serviceAddress.city == "London"
    And match response.serviceAddress.country == "GB"
    And match response.serviceAddress.geoCoordinates == "POINT(None None)"

    Examples:
      | locationId  |
      | LGB109185   |

  # Scenario to validate audit information for a given location ID
  @ixm @ixm-380 @location @auditDetails
  Scenario Outline: Validate audit details for a given location ID
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.audit.createdBy == "#string"
    And match response.audit.createdTs == "#string"
    And match response.audit.lastModifiedBy == "#string"
    And match response.audit.lastModifiedTs == "#string"

    Examples:
      | locationId  |
      | LGB109185   |

  # Scenario to validate response with empty attributes array
  @ixm @ixm-380 @location @attributes
  Scenario Outline: Validate attributes for a given location ID
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.attributes == "#array"
    And match response.attributes.length == 0

    Examples:
      | locationId  |
      | LGB109185   |

  # Scenario to validate response with empty parent foreign references array
  @ixm @ixm-380 @location @foreignReferences
  Scenario Outline: Validate parent foreign references for a given location ID
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.parentForeignReferences == "#array"
    And match response.parentForeignReferences.length == 0

    Examples:
      | locationId  |
      | LGB109185   |

  # Scenario to validate inactive service status
  @ixm @ixm-380 @location @serviceStatus
  Scenario Outline: Validate service status for inactive status
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.serviceStatus == "#boolean"

    Examples:
      | locationId  |
      | LGB109185   |

  # Scenario to validate geo-coordinates for None value
  @ixm @ixm-380 @location @geoCoordinates
  Scenario Outline: Validate geo-coordinates for None value
    Given url '/location/<locationId>'
    When method get
    Then status 200
    And match response.serviceAddress.geoCoordinates == "POINT(None None)"

    Examples:
      | locationId  |
      | LGB109185   |