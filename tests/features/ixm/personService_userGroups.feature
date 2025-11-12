Feature: Person Service - User Groups

  @getuserGroups
  # Endpoint: GET /user-groups
  # This endpoint is to retrieve list of all User Groups
  Scenario: List All types of User Groups
    Given headers {"Authorization":"","x-id-token":""}
    Given url '/user-groups'
    When method get
    Then status 200
    Then match response.data is array
      Then match response.data.length >= 1
      And match response.data[0].id == "#string"
      And match response.data[0].buildingId == "#string"
      And match response.data[0].name == "#string"
      And match response.data[0].description == "#string"
      And match response.data[0].members is array
      Then match response.data[0].members.length >= 0

  @getPromptnegative @get
  # Endpoint: GET /identity/{identityId}/prompt
  # This endpoint is to retrieve list of all Prompts associated to an Identity
  Scenario: List All types of Prompts based on IdentityId
    Given headers {"Authorization":"","x-id-token":""}
    Given url '/identity/{identityId}/prompt' with path parameters {"identityId": "<invalid_identityId>"}
    When method get
    Then status 400
    Then response contains text "IdentityId does not exist,please input a valid IdentityId: <invalid_identityId>"

    Examples:
      | invalid_identityId        |
      | 68b622c26c3b3c74bb23fc3a |

  @createUserGroup @updateUserGroup @deleteUserGroup @get @test
  # Endpoint: POST /user-groups
  # This create Update and Delete UserGroup scenario
  Scenario: Create Update and Delete UserGroup

    # First: Create the UserGroup
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/user-groups'
    Given request with variables
      """
      {
    "buildingId": "<buildingId>",
    "name": "<name>",
    "description": "<description>",
    "memberIds": ["<memberId1>","<memberId2>"]
    }
      """
    When method post
    Then status 201
      And match response.id == "#string"
      And match response.buildingId == "<buildingId>"
      And match response.name == "<name>"
      And match response.description == "<description>"
      #And match response.memberIds == ["<memberId1>", "<memberId2>"]
      And capture def userGroupId = response.id

    # Then: Update the user group using the stored ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/user-groups/{userGroupId}' with path parameters {"userGroupId": "$userGroupId"}
    Given request with variables
      """
      {
    "buildingId": "<buildingId>",
    "name": "<updatedName>",
    "description": "<description>",
    "memberIds": [
        "<memberId1>",
        "<memberId2>"
    ]
}
      """
    When method put
    Then status 200
      And match response ==
      """
      {
        "id": "#string",
        "buildingId": "<buildingId>",
    "name": "<updatedName>",
    "description": "<description>",
    "memberIds": "#array"
      }
      """
      And match response.id == "$userGroupId"
      And match response.buildingId == "<buildingId>"
      And match response.name == "<updatedName>"
      And match response.description == "<description>"
      #And match response.memberIds == ["<memberId1>", "<memberId2>"]

    # Then: Delete the prompt using the stored ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/user-groups'
    When method delete
    Then status 204
    Examples:
      | buildingId | name        | description                           | memberId1    | memberId2                   | updatedName |
      | LUK100002  | QA Group | Creating this group for testing CURD operations | a07c329069451b0c15966fdb | 8b85faca8f8251b4fa06156f | QA Group_updated |