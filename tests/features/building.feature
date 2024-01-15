Feature: Building service
  Buidling service feature

  @building @regression
  Scenario Outline: Validate the domain configs
    Validate the domain config, client ID and provider name for the client

    Given url '/domainconfig/domain/?domainname=<domainname>'
    When method get
    Then status 200
    And match response == { "domainId": "#notnull" }
    And match response.domainId == "#uuid"
    And match response ==
      | clientId             | abce679a-06c1-4ec7-8f11-3f396d860fc2     |
      | providerName         | Azure AD                                 |

    Examples:
       | domainname |
       | cbre.com   |

  @building @regression
  Scenario: Validate the building country info
    Validate the country info for the building

    Given url '/building/country'
    When method get
    Then status 200
    And match response[0].id == "#uuid"
    And match response[0] ==
    | currencyCode             |     #notnull    |
    | currencyName              | #notnull    |
    | id             |     #uuid    |
    | isoCode              | #notnull    |
    Given url '/building/country'
    And path response[0].id
    When method get
    Then status 200
    And match response ==
    | currencyCode             |     #notnull    |
    | currencyName              | #notnull    |
    | id             |     #uuid    |
    | isoCode              | #notnull    |

  @building @regression
  Scenario: Validate the find the all buildings by customerId
    Get the all the buildings by customer ID
    Given url '/building/location?customerId=3310d814-0e32-46ba-90d8-140e3216ba81'
    When method get
    Then status 200
    And match response[0].id == "#uuid"
    Given url '/building'
    And path response[0].id
    When method get
    Then status 200
    And match response.geographyIds == { "regionSpaceId": "#notnull", "countrySpaceId": "#notnull", "stateSpaceId": "#notnull"}
    And match response.auditInfo == { "createDate": "#notnull", "createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}
    And match response.address == { "address": "#notnull", "city": "#notnull", "country": "#notnull", "countryId": "#notnull"}