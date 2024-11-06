Feature: All the app Role API's will be consumed through this service. These API's will be consumed by mobile/portal applications.

  @role @regression
  Scenario: Add a record to collection
    Validate whether we are able to add Add a record to collection

    Given url '/role'
    Given request {"name":"Test-Role","description":"Test A Role"}
    Given request.name = "Test-Role"
    Given request.description = "Test A Role"
    When I updated the request for "name" field
    And method post
    When wait for 2 seconds
    Then status 201
    And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}
    And match response.description == "#string"
    And match response.id == "#uuid"
    And match response.name == "#notnull"

  @role @regression
  Scenario: get all record to collection
    Validate whether we are able to fetch all records of a collection

    Given url '/role'
    And method get
    When wait for 2 seconds
    Then status 200
    And match response.[0].auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}
    And match response.[0].id == "#uuid"
    And match response.[0].name == "#notnull"
  
  @role @regression
  Scenario: delete a record to collection
    Validate whether we are able to add Add a record to collection

    Given url '/role'
    Given request {"name":"Test-Role","description":"Test A Role"}
    Given request.name = "Test-Role"
    Given request.description = "Test A Role"
    When I updated the request for "name" field
    And method post
    When wait for 2 seconds
    Then status 201
    And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}
    And match response.description == "#string"
    And match response.id == "#uuid"
    And match response.name == "#notnull"
    Given url '/role'
    And path request.id
    And method delete
    Then status 201

  @role @regression
  Scenario: Validate the bad request for Role
    Validate whether we are able to add duplicated record to collection

    Given url '/role'
    Given request {"name":"Test-Role","description":"Test A Role"}
    Given request.name = "Test-Role"
    Given request.description = "Test A Role"
    When I updated the request for "name" field
    And method post
    When wait for 2 seconds
    Then status 201
    And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}
    And match response.description == "#string"
    And match response.id == "#uuid"
    And match response.name == "#notnull"
    Given url '/role'
    Given request 
    | name   | response.name                  |
    | description             |     TestDesc    |
    And method post
    When wait for 2 seconds
    Then status 400

  @role @regression
  Scenario: Get a record by Id
    Validate whether we are able to get a record by id from collection

    Given url '/role'
    Given request {"name":"Test-Role","description":"Test A Role"}
    Given request.name = "Test-Role"
    Given request.description = "Test A Role"
    When I updated the request for "name" field
    And method post
    When wait for 2 seconds
    Then status 201
    And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}
    And match response.id == "#uuid"
    And match response.name == "#notnull"
    Given url '/role'
    And path response.id
    And method get
    When wait for 2 seconds
    Then status 200
    And match response.id == "#uuid"
    And match response.name == "#notnull"