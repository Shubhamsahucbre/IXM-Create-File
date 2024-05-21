Feature: Building Geography Service
All geographical location API's will exposed from this service. Geographical information which displays in mobile application through these API's. Using these API's, anyone can add, update, delete the location details of the building as per the need/requirement with the help of HOST platform. 
  
  @buildingGeography @regression
  Scenario Outline: Create a Country
    Validate the whether we are able to Create country
  
    Given url '/building/country'
    Given request
    | name   | <name>                  |
    | mobilePrefix   | <mobilePrefix>                  |
    | isoCode   | <isoCode>                  |
    | currencyName   | <currencyName>                  |
    | currencyCode   | <currencyCode>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    And match response.currencyCode == "<currencyCode>"
    And match response.currencyName == "<currencyName>"
    And match response.isoCode == "<isoCode>"
    And match response.mobilePrefix == "<mobilePrefix>"
    And match response.name == "<name>"
    Given url '/building/country'
    And path response.id
    Given request {}
    When method get
    When wait for 2 seconds
    Then status 200
    And match response.currencyCode == "<currencyCode>"
    And match response.currencyName == "<currencyName>"
    And match response.isoCode == "<isoCode>"
    And match response.mobilePrefix == "<mobilePrefix>"
    And match response.name == "<name>"
    Given url '/building/country'
    And path response.id
    When method delete
    When wait for 2 seconds
    Then status 204

    Examples: 
    | name                   | mobilePrefix                   | isoCode                   | currencyName                   | currencyCode                   | 
    | TestCountry13                   | +99                   | 009                   | GSK                   | *                   |

  
  @buildingGeography @regression
  Scenario Outline: Find Country By Id
    Validate the whether we are able to find country by Id
  
    Given url '/building/country'
    Given request
    | name   | <name>                  |
    | mobilePrefix   | <mobilePrefix>                  |
    | isoCode   | <isoCode>                  |
    | currencyName   | <currencyName>                  |
    | currencyCode   | <currencyCode>                  |
    When method post
    When wait for 2 seconds
    Then status 201

    Given url '/building/country'
    And path response.id
    Given request {}
    When method get
    When wait for 2 seconds
    Then status 200
    And match response.currencyCode == "<currencyCode>"
    And match response.currencyName == "<currencyName>"
    And match response.isoCode == "<isoCode>"
    And match response.mobilePrefix == "<mobilePrefix>"
    And match response.name == "<name>"
    Given url '/building/country'
    And path response.id
    When method delete
    When wait for 2 seconds
    Then status 204

    Examples: 
    | name                   | mobilePrefix                   | isoCode                   | currencyName                   | currencyCode                   | 
    | TestCountry4                   | +99                   | 009                   | GSK                   | *                   |

  @buildingGeography @regression
  Scenario Outline: Delete a Country By Id
    Validate the whether we are able to delete a country by Id
  
    Given url '/building/country'
    Given request
    | name   | <name>                  |
    | mobilePrefix   | <mobilePrefix>                  |
    | isoCode   | <isoCode>                  |
    | currencyName   | <currencyName>                  |
    | currencyCode   | <currencyCode>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    And match response.currencyCode == "<currencyCode>"
    And match response.currencyName == "<currencyName>"
    And match response.isoCode == "<isoCode>"
    And match response.mobilePrefix == "<mobilePrefix>"
    And match response.name == "<name>"
    Given url '/building/country'
    And path response.id
    When method delete
    When wait for 2 seconds
    Then status 204

    Examples: 
    | name                   | mobilePrefix                   | isoCode                   | currencyName                   | currencyCode                   | 
    | TestCountry5                   | +99                   | 009                   | GSK                   | *                   |

  @buildingGeography @regression
  Scenario Outline: Create a Timezone
    Validate the whether we are able to Create a timezone
  
    Given url '/building/timezone'
    Given request
    | displayName   | <displayName>                  |
    | name   | <name>                  |
    | gmtstandard   | <gmtstandard>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
    And match response.displayName == "<displayName>"
    And match response.gmtstandard == "<gmtstandard>"
    And match response.name == "<name>"
    Given url '/building/timezone'
    And path response.id
    Given request {}
    When method get
    When wait for 2 seconds
    Then status 200    
    Given url '/building/timezone'
    And path response.id
    When method delete
    When wait for 2 seconds
    Then status 204

    Examples: 
    | displayName                   | name                   | gmtstandard                   |
    | TestTimeZone                   | GSZONE                   | GMT-5                   |

  @buildingGeography @regression
  Scenario Outline: Get a Timezone by Id
    Validate the whether we are able to get a timezone by Id
  
    Given url '/building/timezone'
    Given request
    | displayName   | <displayName>                  |
    | name   | <name>                  |
    | gmtstandard   | <gmtstandard>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    Given url '/building/timezone'
    And path response.id
    Given request {}
    When method get
    When wait for 2 seconds
    Then status 200
    And match response.displayName == "<displayName>"
    And match response.gmtstandard == "<gmtstandard>"
    And match response.name == "<name>"
    Given url '/building/timezone'
    And path response.id
    When method delete
    When wait for 2 seconds
    Then status 204

    Examples: 
    | displayName                   | name                   | gmtstandard                   |
    | TestTimeZone                   | GSZONE                   | GMT-5                   |

  @buildingGeography @regression
  Scenario Outline: Delete a Timezone by Id
    Validate the whether we are able to delete a timezone by Id
  
    Given url '/building/timezone'
    Given request
    | displayName   | <displayName>                  |
    | name   | <name>                  |
    | gmtstandard   | <gmtstandard>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    And match response.displayName == "<displayName>"
    And match response.gmtstandard == "<gmtstandard>"
    And match response.name == "<name>"
    Given url '/building/timezone'
    And path response.id
    When method delete
    When wait for 2 seconds
    Then status 204

    Examples: 
    | displayName                   | name                   | gmtstandard                   |
    | TestTimeZone                   | GSZONE                   | GMT-5                   |

  @buildingGeography @regression
  Scenario: Find all countries
    Validate the whether we are able to find all countries
  
    Given url '/building/country'
    When method get
    When wait for 2 seconds
    Then status 200
    And match response == "#array"

  @buildingGeography @regression
  Scenario Outline: Find all states
    Validate the whether we are able to find all states
  
    Given url '/building/country/<timezoneId>'
    When method get
    When wait for 2 seconds
    Then status 200

    Examples: 
    | timezoneId                   |
    | a1dc4377-7eaf-4184-bc87-6f4bbc1734af                   |

  @buildingGeography @regression
  Scenario: Find all timezones
    Validate the whether we are able to find all timezones
  
    Given url '/building/timezone'
    When method get
    When wait for 2 seconds
    Then status 200
    And match response == "#array"

  @buildingGeography @regression
  Scenario Outline: validate a scenario creating duplicated Country
    Validate the whether we are able to Create duplicated country
  
    Given url '/building/country'
    Given request
    | name   | <name>                  |
    | mobilePrefix   | <mobilePrefix>                  |
    | isoCode   | <isoCode>                  |
    | currencyName   | <currencyName>                  |
    | currencyCode   | <currencyCode>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    Given url '/building/country'
    Given request
    | name   | <name>                  |
    | mobilePrefix   | <mobilePrefix>                  |
    | isoCode   | <isoCode>                  |
    | currencyName   | <currencyName>                  |
    | currencyCode   | <currencyCode>                  |
    When method post
    When wait for 2 seconds
    Then status 500

    Examples: 
    | name                   | mobilePrefix                   | isoCode                   | currencyName                   | currencyCode                   | 
    | TestCountryD3                   | +99                   | 009                   | GSK                   | *                   |
  

  @buildingGeography @regression
  Scenario Outline: validate whether we are able to create a state
    Validate the whether we are able to Create state for a country
  
    Given url '/building/country'
    Given request
    | name   | <name>                  |
    | mobilePrefix   | <mobilePrefix>                  |
    | isoCode   | <isoCode>                  |
    | currencyName   | <currencyName>                  |
    | currencyCode   | <currencyCode>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    And def countrysId = response.id

    Given url '/building/country/${countrysId}/state'
    Given request {"countryId": "${countrysId}", "name": "<stateName>", "code": "<code>"}

    When method post
    When wait for 2 seconds
    Then status 201
    And match response.countryId == "${countrysId}"
    Given url '/building/country/${countrysId}/state'
    And path response.id
    When method delete
    When wait for 2 seconds
    Then status 204

    Given url '/building/country'
    And path ${countrysId}
    When method delete
    When wait for 2 seconds
    Then status 204

    Given url '/building/country'
    And path ${countrysId}
    When method options
    When wait for 2 seconds
    Then status 204

    Given url '/building/country'
    And path ${countrysId}
    Given request {}
    When method get
    When wait for 2 seconds
    Then status 200

    Examples: 
    | name                   | mobilePrefix                   | isoCode                   | currencyName                   | currencyCode                   | stateName                   | code                   |
    | TestCountryS44                   | +99                   | 009                   | GSK                   | *                   | TestStateSD01                   | 142091                   |

  @buildingGeography @regression
  Scenario Outline: validate whether we are able to delete a state for a country
    Validate the whether we are able to delete a state for a country
  
    Given url '/building/country'
    Given request
    | name   | <name>                  |
    | mobilePrefix   | <mobilePrefix>                  |
    | isoCode   | <isoCode>                  |
    | currencyName   | <currencyName>                  |
    | currencyCode   | <currencyCode>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    And def countrysId = response.id

    Given url '/building/country/${countrysId}/state'
    Given request {"countryId": "${countrysId}", "name": "<stateName>", "code": "<code>"}
    When method post
    When wait for 2 seconds
    Then status 201
    And match response.countryId == "${countrysId}"
    And def stateId = response.id
    And def countryId = response.countryId


    Given url '/building/country/${countrysId}/state'
    And path response.id
    When method delete
    When wait for 2 seconds
    Then status 204

    Given url '/building/country'
    And path ${countryId}
    And path '/state'
    And path ${stateId}
    Given request {}
    When method get
    When wait for 2 seconds
    Then status 404

    Given url '/building/country'
    And path ${countrysId}
    When method get
    When wait for 2 seconds
    Then status 200

    Given url '/building/country'
    And path ${countrysId}
    When method delete
    When wait for 2 seconds
    Then status 204
    Examples: 
    | name                   | mobilePrefix                   | isoCode                   | currencyName                   | currencyCode                   | stateName                   | code                   | stateName1                   | code1                   |
    | TestCountryU99                   | +99                   | 009                   | GSK                   | *                   | TestStateZ901                   | Z112091                   | UpdatedTestStateZD01                   | UZ12091                   |

