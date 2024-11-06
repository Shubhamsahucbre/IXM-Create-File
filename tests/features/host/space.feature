Feature: All space API's will be consumed through this service. Using these API's, user can perform read/write operations of spaces with the help of HOST platform.
Space service feature

  @space @regression
  Scenario Outline: Create a space from portal
    Validate whether able to Create a space from portal

    Given url '/space'
    And request {"name":"TEST-COMMON","friendlyName":"Test-Common","type":"<type>","parentSpaceId":"<parentSpaceId>","description":"<description>","mapSpaceXRefId":"TEST-COMMON","tags":[],"identifiers":{"mapSpaceXRefId":"TEST-COMMON","sharedSpace":false},"customerId":"<customerId>","status":"Disabled"}
    Given request.name = random("TEST-COMMON")
    Given request.mapSpaceXRefId = random("TEST-COMMON")
    Given request.friendlyName = random("Test-Common")
    Given request.name = random("TEST-COMMON")
    Given request.mapSpaceXRefId = random("TEST-COMMON")
    Given request.friendlyName = random("Test-Common")
    When method post
    Then status 201
    And match response.description == "<description>"
    And match response.friendlyName == "#string"
    And match response.id == "#uuid"
    And match response.name == "#string"
    And match response.parentSpaceId == "<parentSpaceId>"
    And match response.customerId == "<customerId>"
    Given url '/space'
    And path response.id
    When method delete
    Then status 204
    Given url '/space'
    And path responseId
    When method get
    And wait for 5 seconds
    Then status 200
    And match response == {}
  
    Examples: 
    | parentSpaceId                   | customerId                   | type                   | description                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | 3310d814-0e32-46ba-90d8-140e3216ba81                   | Area                   | API-Automation-Test                   |

  @space @regression
  Scenario Outline: Find Space By Space Id
    Validate whether able to Find Space By Space Id

    Given url '/space'
    And request {"name":"TEST-COMMON","friendlyName":"Test-Common","type":"<type>","parentSpaceId":"<parentSpaceId>","description":"<description>","mapSpaceXRefId":"TEST-COMMON","tags":[],"identifiers":{"mapSpaceXRefId":"TEST-COMMON","sharedSpace":false},"customerId":"<customerId>","status":"Disabled"}
    Given request.name = random("TEST-COMMON")
    Given request.mapSpaceXRefId = random("TEST-COMMON")
    Given request.friendlyName = random("Test-Common")
    When method post
    Then status 201
    Given url '/space'
    And path response.id
    When method get
    Then status 200
    And match response.description == "<description>"
    And match response.friendlyName == "#string"
    And match response.id == "#uuid"
    And match response.name == "#string"
    And match response.parentSpaceId == "<parentSpaceId>"
    And match response.customerId == "<customerId>"
    Given url '/space'
    And path response.id
    When method delete
    Then status 204
  
    Examples: 
    | parentSpaceId                   | customerId                   | type                   | description                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | 3310d814-0e32-46ba-90d8-140e3216ba81                   | Area                   | API-Automation-Test                   |

  @space @regression
  Scenario Outline: Delete a Space By Space Id
    Validate whether able to delete a Space By Space Id

    Given url '/space'
    And request {"name":"TEST-COMMON","friendlyName":"Test-Common","type":"<type>","parentSpaceId":"<parentSpaceId>","description":"<description>","mapSpaceXRefId":"TEST-COMMON","tags":[],"identifiers":{"mapSpaceXRefId":"TEST-COMMON","sharedSpace":false},"customerId":"<customerId>","status":"Disabled"}
    Given request.name = random("TEST-COMMON")
    Given request.mapSpaceXRefId = random("TEST-COMMON")
    Given request.friendlyName = random("Test-Common")
    When method post
    Then status 201
    And def responseId = response.id
    Given url '/space'
    And path response.id
    When method get
    Then status 200
    Given url '/space'
    And path response.id
    When method delete
    Then status 204
    Given url '/space'
    And path responseId
    When method get
    And wait for 5 seconds
    Then status 200
    And match response == {}
  
    Examples: 
    | parentSpaceId                   | customerId                   | type                   | description                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | 3310d814-0e32-46ba-90d8-140e3216ba81                   | Area                   | API-Automation-Test                   |


  @space @regression
  Scenario Outline: Find All Spaces
    Validate whether able to Find All Spaces

    Given url '/space/search/?spaceRootId=<parentSpaceId>&includeDevices=true&spaceType=<type>&spaceRootType=<spaceRootType>&pageNo=1&pageSize=10'
    When method get
    Then status 200
    And match response.count == "#notnull"
    And match response.collections == "#array"
    And match response.collections[0].id == "#uuid"
    And match response.collections[0].name == "#string"
    And match response.collections[0].parentSpaceId == "<parentSpaceId>"
    And match response.collections[0].type == "<type>"
  
    Examples: 
    | parentSpaceId                   | spaceRootType                   | type                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | Area                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | Room                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | DeskArea                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | POI                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | WorkArea                   |

  @space @regression
  Scenario Outline: Find All Spaces of type Desk
    Validate whether able to Find All Spaces of type Desk

    Given url '/space/search/?spaceRootId=<parentSpaceId>&includeDevices=true&spaceType=<type>&spaceRootType=<spaceRootType>&pageNo=1&pageSize=10'
    When method get
    Then status 200
    And match response.count == "#number"
    And match response.collections == "#array"
    And match response.collections[0].id == "#uuid"
    And match response.collections[0].name == "#string"
    And match response.collections[0].type == "<type>"
  
    Examples: 
    | parentSpaceId                   | spaceRootType                   | type                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | Desk                   |

  @space @regression
  Scenario Outline: Search Spaces
    Validate whether able to Find spaces with multiple parameters.

    Given url '/space/searchByRootIds/?spaceRootIds=<parentSpaceId>&includeDevices=true&spaceType=<type>&spaceRootType=<spaceRootType>&pageNo=1&pageSize=10'
    When method get
    Then status 200
    And match response == "#array"
    And match response[0].id == "#uuid"
    And match response[0].name == "#string"
    And match response[0].parentSpaceId == "<parentSpaceId>"
    And match response[0].type == "<type>"
    And match response[0].customerId == "#uuid"
    And match response[0].floorId == "#uuid"
    And match response[0].mapSpaceXRefId == "#string"
    
    Examples: 
    | parentSpaceId                   | spaceRootType                   | type                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | Area                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | Room                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | DeskArea                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | POI                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | WorkArea                   |


  @space @regression
  Scenario Outline: Find Space Count By Parent Id
    Validate whether able to Find space type count by parent Id

    Given url '/space/count/<parentSpaceId>/?spaceType=<type>&spaceRootType=<spaceRootType>'
    When method get
    Then status 200
    And match response == "#array"
    And match response[0].spaceType == "<type>"
    And match response[0].count == "#number"
    
    Examples: 
    | parentSpaceId                   | spaceRootType                   | type                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | Area                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | Room                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | DeskArea                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | POI                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | Floor                   | WorkArea                   |

  @space @regression
  Scenario Outline: Find Direct Children Spaces
    Validate whether able to Find direct children spaces for the parent and included device is false

    Given url '/space/searchParent?parentSpaceId=<parentSpaceId>&includeDevices=<includeDevices>'
    When method get
    Then status 200
    And match response == "#array"
    And match response[0].id == "#uuid"
    And match response[0].name == "#string"
    And match response[0].parentSpaceId == "<parentSpaceId>"
    And match response[0].customerId == "#uuid"
    And match response[0].floorId == "#uuid"
    And match response[0].mapSpaceXRefId == "#string"

    Examples: 
    | parentSpaceId                   | includeDevices                   | type                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | false                   | Area                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | false                   | Room                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | false                   | DeskArea                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | false                   | POI                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | false                   | WorkArea                   |

  @space @regression
  Scenario Outline: Find Direct Children Spaces
    Validate whether able to Find direct children spaces for the parent and included device is true

    Given url '/space/searchParent?parentSpaceId=<parentSpaceId>&includeDevices=<includeDevices>'
    When method get
    Then status 200
    And match response == "#array"
    And match response[0].id == "#uuid"
    And match response[0].name == "#string"
    And match response[0].parentSpaceId == "<parentSpaceId>"
    And match response[0].customerId == "#uuid"
    And match response[0].floorId == "#uuid"
    And match response[0].mapSpaceXRefId == "#string"
    And match response[0].devices == "#array"


    Examples: 
    | parentSpaceId                   | includeDevices                   | type                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | true                   | Area                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | true                   | Room                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | true                   | DeskArea                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | true                   | POI                   |
    | 638f4a37-8616-419e-8f4a-378616319eb2    | true                   | WorkArea                   |