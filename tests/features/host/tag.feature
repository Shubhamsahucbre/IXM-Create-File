Feature: All the tag API's will be exposed through this service. Using these API's , user can perform read/write operationsas per requirement through the HOST platform
Tag service feature

  @tag @regression
  Scenario Outline: Create a Tag
    Validate whether able to create a tag

    Given url '/tag'
    And request {"tagType":"<tagType>","categoryId":"_","tagName":"<tagName>","tagDisplayOrder":<tagDisplayOrder>,"buildingId":"","createdBy":""}
    Given request.tagName = random("<tagName>")
    When method post
    Then status 201
    And match response.id == "#uuid"
    And match response.tagId == "#uuid"
    And match response.tagName == "<tagName>"
    And match response.tagType == "<tagType>"
    And match response.tagDisplayOrder == "<tagDisplayOrder>"
    
    Examples: 
    | tagType                   | tagName                   | tagDisplayOrder                   |
    | Points of Interest    | Test-API-Tag                   | 3                   |
  
  @tag @regression
  Scenario Outline: Delete a Tag
    Validate whether able to delete a tag

    Given url '/tag'
    And request {"tagType":"<tagType>","categoryId":"_","tagName":"<tagName>","tagDisplayOrder":<tagDisplayOrder>,"buildingId":"","createdBy":""}
    Given request.tagName = random("<tagName>")
    When method post
    Then status 201
    And match response.id == "#uuid"
    And match response.tagId == "#uuid"
    And match response.tagName == "<tagName>"
    And match response.tagType == "<tagType>"
    And match response.tagDisplayOrder == "<tagDisplayOrder>"

    Given url '/tag'
    And path response.tagId
    When method delete
    Then status 200

    
    Examples: 
    | tagType                   | tagName                   | tagDisplayOrder                   |
    | Points of Interest    | Test-API-Tag-1                   | 5                   |

  @tag @regression
  Scenario Outline: Find a Tag by tagId
    Validate whether able to find a tag by id

    Given url '/tag'
    And request {"tagType":"<tagType>","categoryId":"_","tagName":"<tagName>","tagDisplayOrder":<tagDisplayOrder>,"buildingId":"","createdBy":""}
    Given request.tagName = random("<tagName>")
    When method post
    Then status 201
    And match response.id == "#uuid"
    And match response.tagId == "#uuid"
    And match response.tagName == "<tagName>"
    And match response.tagType == "<tagType>"
    And match response.tagDisplayOrder == "<tagDisplayOrder>"

    Given url '/tag'
    And path response.tagId
    When method get
    Then status 200
    And match response.id == "#uuid"
    And match response.tagId == "#uuid"
    And match response.tagName == "<tagName>"
    And match response.tagType == "<tagType>"
    And match response.tagDisplayOrder == "<tagDisplayOrder>"

    Given url '/tag'
    And path response.tagId
    When method delete
    Then status 200

    
    Examples: 
    | tagType                   | tagName                   | tagDisplayOrder                   |
    | Points of Interest    | Test-API-Tag-2                   | 4                   |

  @tag @regression
  Scenario Outline: Find a Tag by using invalid tagId
    Validate whether able to find a tag by invalid id

    Given url '/tag'
    And path <tagId>
    When method get
    Then status 404
    And match response.errorCode == "NOT_FOUND"
    And match response.message == "Tag object is not found for tagId: <tagId>"
    And match response.httpStatus == "NOT_FOUND"
    Examples: 
    | tagId                   |
    | 856e4bae9-596f-492b-b58c-b5e303091365                   |