Feature: All the app menu API's will be consumed through this service. App menus will be configured through portal application by using these API's. It is configured at building level. Once it is configured through portal , the end user can see different app menus through HOST app.

  @appMenu @regression @1
  Scenario: Create App Menu
    Validate whether we are able to Create AppMenu Collections

    Given url '/config/appmenu'
    Given request {"name": "Test", "key": "appMenu.TEST", "order": 5, "enabled": false}
    Given request.name = "Test"
    Given request.key = "appMenu"
    When I updated the request for "key" field prepended with "appMenu"
    And method post
    When wait for 2 seconds
    Then status 201
    And match response.id == "#uuid"
    And match response.key == "#notnull"
    And match response.name == "#string"
    And match response.enabled == "#boolean"
    Given url '/config/appmenu'
    And path response.id
    When method delete
    Then status 200

    Given url '/config/appmenu'
    And path response.id
    When method get
    Then status 404

  @appMenu @regression
  Scenario: Update App Menu By Id
    Validate whether we are able to Update App Menu By Card Id

    Given url '/config/appmenu'
    Given request {"name": "Test", "key": "appMenu.TEST", "order": 5, "enabled": false}
    Given request.name = "Test"
    Given request.key = "appMenu"
    When I updated the request for "key" field prepended with "appMenu"
    And method post
    When wait for 2 seconds
    Then status 201
    Given url '/config/appmenu'
    And path response.id
    Given request {"name": "Test", "key": "appMenu.TEST", "order": 5, "enabled": false}
    When I updated the request for "name" field
    When I updated the request for "key" field prepended with "appMenu"
    And method put
    When wait for 2 seconds
    Then status 200
    And match response.id == "#uuid"
    And match response.key == "#notnull"
    And match response.name == "#string"
    And match response.enabled == "#boolean"

    Given url '/config/appmenu'
    And path response.id
    When method delete
    Then status 200
    Given url '/config/appmenu'
    And path response.id
    When method get
    Then status 404

  @appMenu @regression
  Scenario: Delete App Menu By Id
    Validate whether we are able to delete App Menu By Card Id

    Given url '/config/appmenu'
    Given request {"name": "Test", "key": "appMenu.TEST", "order": 5, "enabled": false}
    Given request.name = "Test"
    Given request.key = "appMenu"
    When I updated the request for "key" field prepended with "appMenu"
    And method post
    When wait for 2 seconds
    Then status 201
    Given url '/config/appmenu'
    And path response.id
    Given request {"name": "Test", "key": "appMenu.TEST", "order": 5, "enabled": false}
    When I updated the request for "name" field
    When I updated the request for "key" field prepended with "appMenu"
    And method put
    When wait for 2 seconds
    Then status 200

    Given url '/config/appmenu'
    And path response.id
    When method delete
    Then status 200
    Given url '/config/appmenu'
    And path response.id
    When method get
    Then status 404

  @appMenu @regression
  Scenario: Find App Menu By Id
    Validate whether we are able to Find App Menu By Card Id

    Given url '/config/appmenu'
    Given request {"name": "Test", "key": "appMenu.TEST", "order": 5, "enabled": false}
    Given request.name = "Test"
    Given request.key = "appMenu"
    When I updated the request for "key" field prepended with "appMenu"
    And method post
    When wait for 2 seconds
    Then status 201
    Given url '/config/appmenu'
    And path response.id
    When method get
    Then status 200
    And match response.id == "#uuid"
    And match response.key == "#notnull"
    And match response.name == "#string"
    And match response.enabled == "#boolean"

    Given url '/config/appmenu'
    And path response.id
    When method delete
    Then status 200
    Given url '/config/appmenu'
    And path response.id
    When method get
    Then status 404

  @appMenu @regression
  Scenario: Find All AppMenus
    Validate whether we are able to Find All AppMenus

    Given url '/config/appmenus'
    And method get
    When wait for 2 seconds
    Then status 200
    And match response.[0].id == "#uuid"
    And match response.[0].key == "#notnull"
    And match response.[0].name == "#string"
    And match response.[0].enabled == "#boolean"

  @appMenu @regression
  Scenario Outline: Find App Menu By Invalid Id
    Validate whether we are able to find App Menu By InvalidCard Id

    Given url '/config/appmenus'
    And path <appMenuId>
    When method get
    When wait for 2 seconds
    Then status 404

    Examples: 
    | appMenuId                     | 
    | 62845D52-10ee-4199-a0b1-e4c530bd5b93     | 