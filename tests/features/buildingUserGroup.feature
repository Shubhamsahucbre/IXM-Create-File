Feature: Building UserGroup
All user group information will be exposed through these API's using this service. User group API's will be consumed by HOST portal application to perform create/update/delete/find the user group information. 
  @buildingUserGroup @regression
  Scenario Outline: Validate the Find All User Groups
    Validate the Find All User Groups for a building based on building ID

    Given url '/building/<buildingId>/usergroup'
    When method get
    Then status 200
    And match response[0].auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
    And match response[0].buildingId == "<buildingId>"
    And match response[0].id == "#uuid"
    And match response[0].customerId == "#uuid"
    And match response[0].name == "#string"
    And match response[0].code == "#string"

    Examples: 
      | buildingId                   | 
      | 83559b06-7981-4c38-ae49-9a5f68c58ee4     |

    @buildingUserGroup @regression
    Scenario Outline: Create a User Group
      Validate the whether we are able to Create User Group
    
      Given url '/building/<buildingId>/usergroup'
      Given request
      | name   | <name>                  |
      | code   | <code>                  |
      When method post
      When wait for 2 seconds
      Then status 201
    
      And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
      And match response.buildingId == "<buildingId>"
      And match response.id == "#uuid"
      And match response.customerId == "#uuid"
      And match response.name == "<name>"
      And match response.code == "<code>"
      Given url '/building/<buildingId>/usergroup'
      And path response.id
      Given request {}
      When method delete
      Then status 204

      Examples: 
      | buildingId                   | name                   | code                   |
      | 83559b06-7981-4c38-ae49-9a5f68c58ee4     | TestEmployeeGroup01x                   | TestEmployeeGroup01x                   |

    @buildingUserGroup @regression
    Scenario Outline: Find a Building User Group by Id
      Validate the whether we are able to find a Building User Group by ID
    
      Given url '/building/<buildingId>/usergroup'
      Given request
      | name   | <name>                  |
      | code   | <code>                  |
      When method post
      When wait for 2 seconds
      Then status 201
      Given url '/building/<buildingId>/usergroup'
      And path response.id
      Given request {}
      When method get
      Then status 200
      And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
      And match response.buildingId == "<buildingId>"
      And match response.id == "#uuid"
      And match response.customerId == "#uuid"
      And match response.name == "<name>"
      And match response.code == "<code>"

      Given url '/building/<buildingId>/usergroup'
      And path response.id
      Given request {}
      When method delete
      Then status 204    
      Examples: 
      | buildingId                   | name                   | code                   |
      | 83559b06-7981-4c38-ae49-9a5f68c58ee4     | TestEmployeeGroup02x                   | TestEmployeeGroup02x                   |

    @buildingUserGroup @regression
    Scenario Outline: Update the Building User Group
      Validate the whether we are able to update an existing Building User Group
    
      Given url '/building/<buildingId>/usergroup'
      Given request
      | name   | <name>                  |
      | code   | <code>                  |
     When method post
      When wait for 2 seconds
      Then status 201
      Given url '/building/<buildingId>/usergroup'
      And path response.id
      Given request {}
      When method get
      Then status 200
      And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
      And match response.buildingId == "<buildingId>"
      And match response.id == "#uuid"
      And match response.customerId == "#uuid"
      And match response.name == "<name>"
      And match response.code == "<code>"    
      Given url '/building/<buildingId>/usergroup'
      And path response.id
      Given request
      | name   | <updateusergroupname>                  |
      | code   | <updatedusergroupcode>                  |
      When method put
      Then status 200
      And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
      And match response.buildingId == "<buildingId>"
      And match response.id == "#uuid"
      And match response.customerId == "#uuid"
      And match response.name == "<updateusergroupname>"
      And match response.code == "<updatedusergroupcode>"
      Given url '/building/<buildingId>/usergroup'
      And path response.id
      Given request {}
      When method delete
      Then status 204 

      Examples: 
      | buildingId                   | name                   | code                   | updateusergroupname                   | updatedusergroupcode                   |
      | 83559b06-7981-4c38-ae49-9a5f68c58ee4     | TestEmployeeGroup02x                   | TestEmployeeGroup02x                   | TestEmployeeGroup02xx                   | TestEmployeeGroup02xx                   |
 
    @buildingUserGroup @regression
    Scenario Outline: Delete a User Group
      Validate the whether we are able to delete a User Group by ID
    
      Given url '/building/<buildingId>/usergroup'
      Given request
      | name   | <name>                  |
      | code   | <code>                  |
      When method post
      When wait for 2 seconds
      Then status 201
    
      And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
      And match response.buildingId == "<buildingId>"
      And match response.id == "#uuid"
      And match response.customerId == "#uuid"
      And match response.name == "<name>"
      And match response.code == "<code>"
      Given url '/building/<buildingId>/usergroup'
      And path response.id
      Given request {}
      When method delete
      Then status 204

      Examples: 
      | buildingId                   | name                   | code                   |
      | 83559b06-7981-4c38-ae49-9a5f68c58ee4     | TestEmployeeGroup05x                   | TestEmployeeGroup05x                   |


    @buildingUserGroup @regression
    Scenario Outline: Validate the conflict error for a User Group
      Validate the whether we are able to create duplicated User Groups or not, should throw conflict error
    
      Given url '/building/<buildingId>/usergroup'
      Given request
      | name   | <name>                  |
      | code   | <code>                  |
      When method post
      When wait for 2 seconds
      Then status 201
      Given url '/building/<buildingId>/usergroup'
      Given request
      | name   | <name>                  |
      | code   | <code>                  |
      When method post
      When wait for 2 seconds
      Then status 409
      And match response.errorCode == "409 CONFLICT"
      And match response.message == "User group exist with Name : <name>"
      And match response.httpStatus == "CONFLICT"

      Examples: 
      | buildingId                   | name                   | code                   |
      | 83559b06-7981-4c38-ae49-9a5f68c58ee4     | TestEmployeeGroup05x                   | TestEmployeeGroup05x                   |