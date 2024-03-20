Feature: DeepLinks service
All the deep link API's will be consumed through this service. Deep links will be configured through portal application by using these API's. It is configured at building level. Once it is configured through portal , the end user can see different deep links through HOST app

  @deeplinks @regression
  Scenario: Validate the Find All Deep Links
    Validate the Find Deep Links

    Given url '/deeplinks'
    When method get
    Then status 200
    And match response.collections[0] == { "id": "#notnull","name": "#notnull", "type": "#notnull", "path": "#notnull" }
    And match response.count == "#number"

  @deeplinks @regression
  Scenario Outline: Create the Deeplinks
    Validate the whether we are able to Create Deeplinks
  
    Given url '/deeplinks'
    Given request {"name":"<name>","path":"<path>","type":"<type>"}
    When method post
    When wait for 2 seconds
    Then status 201
    And match response.id == "#uuid"
    And match response.name == "<name>"
    And match response.type == "<type>"
    And match response.path == "<path>"
    Given url '/deeplinks'
    And path response.id
    Given request {}
    When method get
    Then status 200
    Given url '/deeplinks'
    And path response.id
    Given request {}
    When method delete
    Then status 200
  
    Examples: 
    | name                   | path                   | type                   |
    | Send an email                   | ActionMenu.SND_A_EMAIL                  | extension.BUILDING_INFO                   |

  @deeplinks @regression
  Scenario Outline: Update the Deeplinks
    Validate the whether we are able to update the Deeplinks
  
    Given url '/deeplinks'
    Given request
    | name   | <name>                  |
    | path   | <path>                  |
    | type   | <type>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    Given url '/deeplinks'
    And path response.id
    Given request
    | name   | <updatedName>                  |
    | path   | <updatedPath>                  |
    | type   | <updatedType>                  |
    When method put
    Then status 200
    And match response.id == "#uuid"
    And match response.name == "<updatedName>"
    And match response.type == "<updatedType>"
    And match response.path == "<updatedPath>"
    Given url '/deeplinks'
    And path response.id
    Given request {}
    When method delete
    Then status 200
  
    Examples: 
    | name                   | path                   | type                   | updatedName                   | updatedPath                   | updatedType                   |
    | Send an email                   | ActionMenu.SND_A_EMAIL                  | extension.BUILDING_INFO                  | Share Location                   | ActionArea.SHARE_LOCATION                   | extension.MAP                   |

  @deeplinks @regression
  Scenario Outline: Find the Deeplinks by Id
    Validate the whether we are able to Find Deeplinks by Id
  
    Given url '/deeplinks'
    Given request
    | name   | <name>                  |
    | path   | <path>                  |
    | type   | <type>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    Given url '/deeplinks'
    And path response.id
    Given request {}
    When method get
    Then status 200
    And match response.id == "#uuid"
    And match response.name == "<name>"
    And match response.type == "<type>"
    And match response.path == "<path>"
    Given url '/deeplinks'
    And path response.id
    Given request {}
    When method delete
    Then status 200
  
    Examples: 
    | name                   | path                   | type                   |
    | Send an email                   | ActionMenu.SND_A_EMAIL                  | extension.BUILDING_INFO                   |

  @deeplinks @regression
  Scenario Outline: Find the Deeplinks by invalid Id
    Validate the whether we are getting valid response when we search with invalid Id
  
    Given url '/deeplinks'
    Given request
    | name   | <name>                  |
    | path   | <path>                  |
    | type   | <type>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    Given url '/deeplinks'
    And path response.id
    Given request {}
    When method get
    Then status 200
    Given url '/deeplinks'
    And path response.id
    Given request {}
    When method delete
    Then status 200
    Given url '/deeplinks'
    And path response.id
    Given request {}
    When method get
    Then status 404
  
    Examples: 
    | name                   | path                   | type                   |
    | Send an email                   | ActionMenu.SND_A_EMAIL                  | extension.BUILDING_INFO                   |

  @deeplinks @regression
  Scenario Outline: Delete Deeplinks by Id
    Validate the whether we are able to delete by using ID
  
    Given url '/deeplinks'
    Given request
    | name   | <name>                  |
    | path   | <path>                  |
    | type   | <type>                  |
    When method post
    When wait for 2 seconds
    Then status 201
    Given url '/deeplinks'
    And path response.id
    Given request {}
    When method delete
    Then status 200
  
    Examples: 
    | name                   | path                   | type                   |
    | Send an email                   | ActionMenu.SND_A_EMAIL                  | extension.BUILDING_INFO                   |