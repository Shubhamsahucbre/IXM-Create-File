Feature: All recent search of space API's will be exposed from this service. All the API's will be consumed by portal/Mobile application. Using these API's, a customer can search the space based on different parameters with the help of HOST platform.
RecentSearch service feature

  @recentSearch @regression
  Scenario Outline: Find space search By spaceroot Id
    Validate whether the user is able to find the space by space id

    Given url '/space/search/?spaceRootId=<spaceRootId>&spaceType=<spaceType>&spaceRootType=<spaceRootType>'
    When method get
    Then status 200
    And match response == "#array"
    And match response[0].id == "#uuid"
    And match response[0].name == "#string"
    And match response[0].friendlyName == "#string"
    And match response[0].parentSpaceId == "#uuid"
    And match response[0].status == "#string"
    And match response[0].type == "#string"
    And match response[0].mapSpaceXRefId == "#string"
    And match response[0].customerId == "#uuid"
    And match response[0].billable == "#boolean"
    
    Examples: 
    | spaceRootId                   |  spaceType                   |  spaceRootType                   | 
    | 3310d814-0e32-46ba-90d8-140e3216ba81    |  Venue                   |  Customer                   | 
  
  @recentSearch @regression
  Scenario Outline: Find space search By invalid spaceroot Id
    Validate whether the user is able to find the space by space id

    Given url '/recentsearch/?spaceType=<spaceType>&campusId=<campusId>'
    And headers {"api-version":"2.0"}
    When method get
    Then status 200
    And match response == {}
    
    Examples: 
    | campusId                   |  spaceType                   |  spaceRootType                   | 
    | 3310d814-0e32-4d6ba-90d8-140e3216ba81   |  Venue                   |  Customer                   |

  @recentSearch @regression
  Scenario Outline: Find recent search queries for a user
    Validate whether the user is able to Find recent search queries for a user

    Given url '/recentsearch/?spaceType=<spaceType>&campusId=<campusId>'
    And headers {"api-version":"2.0"}
    When method get
    Then status 200
    And match response == "#array"    
    
    Examples: 
    |  spaceType                   | campusId                   |
    |  Venue                   | 3310d814-0e32-46ba-90d8-140e3216ba81    |