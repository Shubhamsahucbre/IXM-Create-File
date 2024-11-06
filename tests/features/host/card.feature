Feature: All the card API's will be consumed through this service. Cards will be configured through portal application by using these API's. It is configured at building level. Once it is configured through portal , the end user can see different cards through HOST app.

  @card @regression
  Scenario: Create Card
    Validate whether we are able to Create Card Collections

    Given url '/config/card'
    Given request {"title":"TEST_CARD","key":"card.TESTCARD","order":9,"options":{},"enabled":false}
    Given request.name = "name"
    Given request.key = "card"
    When I updated the request for "key" field prepended with "card"
    And method post
    When wait for 2 seconds
    Then status 201
    And match response.id == "#uuid"
    And match response.title == "#notnull"
    And match response.order == "#number"
    And match response.enabled == "#boolean"
    Given url '/config/card'
    And path response.id
    When method delete
    Then status 200
    Given url '/config/card'
    And path response.id
    When method get
    Then status 404

  @card @regression
  Scenario: Update Card By Id
    Validate whether we are able to Update Card Record By Card Id

    Given url '/config/card'
    Given request {"title":"TEST_CARD","key":"card.TESTCARD","order":9,"options":{},"enabled":false}
    Given request.name = "name"
    Given request.key = "card"
    When I updated the request for "key" field prepended with "card"
    And method post
    When wait for 2 seconds
    Then status 201
    Given url '/config/card'
    And path response.id
    Given request {"title":"TEST_CARD","key":"card.TESTCARD","order":9,"options":{},"enabled":false}
    Given request.name = "name"
    Given request.key = "card"
    When I updated the request for "key" field prepended with "card"
    And method put
    When wait for 2 seconds
    Then status 200
    And match response.id == "#uuid"
    And match response.title == "#notnull"
    And match response.order == "#number"
    And match response.enabled == "#boolean"

    Given url '/config/card'
    And path response.id
    When method delete
    Then status 200
    Given url '/config/card'
    And path response.id
    When method get
    Then status 404

  @card @regression
  Scenario: Find Card By Id
    Validate whether we are able to Update Card Record By Card Id

    Given url '/config/card'
    Given request {"title":"TEST_CARD","key":"card.TESTCARD","order":9,"options":{},"enabled":false}
    Given request.name = "name"
    Given request.key = "card"
    When I updated the request for "key" field prepended with "card"
    And method post
    When wait for 2 seconds
    Then status 201
    Given url '/config/card'
    And path response.id
    When method get
    When wait for 2 seconds
    Then status 200
    And match response.id == "#uuid"
    And match response.title == "#notnull"
    And match response.order == "#number"
    And match response.enabled == "#boolean"
    
    Given url '/config/card'
    And path response.id
    When method delete
    Then status 200
    Given url '/config/card'
    And path response.id
    When method get
    Then status 404

  @card @regression
  Scenario: Delete Card By Id
    Validate whether we are able to Update Card Record By Card Id

    Given url '/config/card'
    Given request {"title":"TEST_CARD","key":"card.TESTCARD","order":9,"options":{},"enabled":false}
    Given request.name = "name"
    Given request.key = "card"
    When I updated the request for "key" field prepended with "card"
    And method post
    When wait for 2 seconds
    Then status 201
    
    Given url '/config/card'
    And path response.id
    When method delete
    Then status 200
    Given url '/config/card'
    And path response.id
    When method get
    Then status 404

  @card @regression
  Scenario: Find all the Cards
    Validate whether we are able to Find All Card Collections

    Given url '/config/cards'
    And method get
    When wait for 2 seconds
    Then status 200
    And match response.[0].id == "#uuid"
    And match response.[0].title == "#notnull"
    And match response.[0].order == "#number"
    And match response.[0].enabled == "#boolean"

  @card @regression
  Scenario Outline: Find Card By Invalid Id
    Validate whether we are able to find Card Record By InvalidCard Id

    Given url '/config/card'
    And path <cardId>
    When method get
    When wait for 2 seconds
    Then status 404

    Examples: 
    | cardId                     | 
    | 62845D52-10ee-4199-a0b1-e4c530bd5b93     | 

  @card1 @regression
  Scenario: Conflict in Cards
    Validate whether we are able to duplicate the Cards

    Given url '/config/card'
    Given request {"title":"TEST_CARD","key":"card.TESTCARD","order":9,"options":{},"enabled":false}
    Given request.title = random()
    Given request.key = random("card")
    And method post
    When wait for 2 seconds
    Then status 201

    Given url '/config/card'
    Given request
    | title   | response.title                  |
    | key   | response.key                  |
    | order   | 9                 |
    | enabled   | false                 |

    When method post
    When wait for 2 seconds
    Then status 409
    And match response.errorCode == "409 CONFLICT"
    And match response.httpStatus == "CONFLICT"