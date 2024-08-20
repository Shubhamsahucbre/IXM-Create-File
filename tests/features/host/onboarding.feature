Feature: All the onboarding API's will be consumed through this service. Onboarding will be configured through portal application by using these API's. It is configured at customer level. Using these API's , one can perform read/write operations to maintain onboard information.

  @onboarding @regression
  Scenario Outline: Create OnBoarding Collections
    Validate whether we are able to Create OnBoarding Collections

    Given url '/config/onboarding'
    Given request {"name":"Test","button1Text":"Test1","button2Text":"Test2","imageText":"Test","imageHelpText":"Test","imageUrl": "<imageUrl>","logoHost":"","logoClient":"","order":2,"enabled":false}
    When I updated the request for "name" field
    When I updated the request for "button1Text" field
    When I updated the request for "button2Text" field
    When I updated the request for "imageText" field
    When I updated the request for "imageHelpText" field
    And method post
    When wait for 2 seconds
    Then status 201
    And match response.id == "#uuid"
    And match response.imageUrl == "<imageUrl>"
    And match response.name == "#string"
    And match response.imageHelpText == "#string"
    And match response.name == "#string"
    And match response.button1Text == "#string"
    And match response.button2Text == "#string"
    And match response.enabled == "#boolean"
    Given url '/config/onboarding'
    And path response.id
    When method delete
    Then status 200

    Given url '/config/onboarding'
    And path response.id
    When method get
    Then status 404

    Examples: 
    | imageUrl                   | 
    | https://hostcontentrepodev.blob.core.windows.net/onboardingcontainer/231a45a9bbea0cdf46d252d43ac09768.jpeg                    |  

  @onboarding @regression
  Scenario Outline: Create OnBoarding Collections and enable the onboarding
    Validate whether we are able to Create OnBoarding Collections and enable the onboarding

    Given url '/config/onboarding'
    Given request {"name":"Test","button1Text":"Test1","button2Text":"Test2","imageText":"Test","imageHelpText":"Test","imageUrl": "<imageUrl>","logoHost":"","logoClient":"","order":2,"enabled":true}
    When I updated the request for "name" field
    When I updated the request for "button1Text" field
    When I updated the request for "button2Text" field
    When I updated the request for "imageText" field
    When I updated the request for "imageHelpText" field
    And method post
    When wait for 2 seconds
    Then status 201
    And match response.id == "#uuid"
    And match response.imageUrl == "<imageUrl>"
    And match response.name == "#string"
    And match response.imageHelpText == "#string"
    And match response.name == "#string"
    And match response.button1Text == "#string"
    And match response.button2Text == "#string"
    And match response.enabled == "#boolean"
    Given url '/config/onboarding'
    And path response.id
    When method delete
    Then status 200

    Given url '/config/onboarding'
    And path response.id
    When method get
    Then status 404

    Examples: 
    | imageUrl                   | 
    | https://hostcontentrepodev.blob.core.windows.net/onboardingcontainer/231a45a9bbea0cdf46d252d43ac09768.jpeg                    |

  @onboarding @regression
  Scenario Outline: Update an OnBoarding Collections and enable the onboarding
    Validate whether we are able to update OnBoarding Collections and enable the onboarding

    Given url '/config/onboarding'
    Given request {"name":"Test","button1Text":"Test1","button2Text":"Test2","imageText":"Test","imageHelpText":"Test","imageUrl": "<imageUrl>","logoHost":"","logoClient":"","order":2,"enabled":true}
    When I updated the request for "name" field
    When I updated the request for "button1Text" field
    When I updated the request for "button2Text" field
    When I updated the request for "imageText" field
    When I updated the request for "imageHelpText" field
    And method post
    When wait for 2 seconds
    Then status 201
    Given url '/config/onboarding'
    And path response.id
    Given request {"name":"Test","button1Text":"Test1","button2Text":"Test2","imageText":"Test","imageHelpText":"Test","imageUrl": "<imageUrl>","logoHost":"","logoClient":"","order":2,"enabled":true}
    When I updated the request for "name" field
    When I updated the request for "button1Text" field
    When I updated the request for "button2Text" field
    When I updated the request for "imageText" field
    When I updated the request for "imageHelpText" field
    And method put
    When wait for 2 seconds
    Then status 200

    And match response.id == "#uuid"
    And match response.imageUrl == "<imageUrl>"
    And match response.name == "#string"
    And match response.imageHelpText == "#string"
    And match response.name == "#string"
    And match response.button1Text == "#string"
    And match response.button2Text == "#string"
    And match response.enabled == "#boolean"
    Given url '/config/onboarding'
    And path response.id
    When method delete
    Then status 200

    Given url '/config/onboarding'
    And path response.id
    When method get
    Then status 404

    Examples: 
    | imageUrl                   | 
    | https://hostcontentrepodev.blob.core.windows.net/onboardingcontainer/231a45a9bbea0cdf46d252d43ac09768.jpeg                    |

  @onboarding @regression
  Scenario Outline: Delete an OnBoarding Collections
    Validate whether we are able to delete OnBoarding Collections

    Given url '/config/onboarding'
    Given request {"name":"Test","button1Text":"Test1","button2Text":"Test2","imageText":"Test","imageHelpText":"Test","imageUrl": "<imageUrl>","logoHost":"","logoClient":"","order":2,"enabled":true}
    When I updated the request for "name" field
    When I updated the request for "button1Text" field
    When I updated the request for "button2Text" field
    When I updated the request for "imageText" field
    When I updated the request for "imageHelpText" field
    And method post
    When wait for 2 seconds
    Then status 201

    Given url '/config/onboarding'
    And path response.id
    When method delete
    Then status 200

    Given url '/config/onboarding'
    And path response.id
    When method get
    Then status 404

    Examples: 
    | imageUrl                   | 
    | https://hostcontentrepodev.blob.core.windows.net/onboardingcontainer/231a45a9bbea0cdf46d252d43ac09768.jpeg                    |

  @onboarding @regression
  Scenario Outline: Find an OnBoarding Collection by ID
    Validate whether we are able to find a OnBoarding Collections by Id

    Given url '/config/onboarding'
    Given request {"name":"Test","button1Text":"Test1","button2Text":"Test2","imageText":"Test","imageHelpText":"Test","imageUrl": "<imageUrl>","logoHost":"","logoClient":"","order":2,"enabled":true}
    When I updated the request for "name" field
    When I updated the request for "button1Text" field
    When I updated the request for "button2Text" field
    When I updated the request for "imageText" field
    When I updated the request for "imageHelpText" field
    And method post
    When wait for 2 seconds
    Then status 201
    Given url '/config/onboarding'
    And path response.id
    And method get
    When wait for 2 seconds
    Then status 200
    And match response.id == "#uuid"
    And match response.imageUrl == "<imageUrl>"
    And match response.name == "#string"
    And match response.imageHelpText == "#string"
    And match response.name == "#string"
    And match response.button1Text == "#string"
    And match response.button2Text == "#string"
    And match response.enabled == "#boolean"
    Given url '/config/onboarding'
    And path response.id
    When method delete
    Then status 200

    Given url '/config/onboarding'
    And path response.id
    When method get
    Then status 404

    Examples: 
    | imageUrl                   | 
    | https://hostcontentrepodev.blob.core.windows.net/onboardingcontainer/231a45a9bbea0cdf46d252d43ac09768.jpeg                    |