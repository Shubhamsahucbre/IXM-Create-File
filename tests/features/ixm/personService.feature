Feature: Person Service
<<<<<<< HEAD


  @shubhamsahu
=======
  @ixm-web
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  # Endpoint: GET /identity/init
  # This endpoint is called by frontend when users access the IXM frontend platform
  # First the API searches if record exists in Identity collection, using the id property derived from the email in ID token:
  # if a record is found, we update the the firstName, lastName , and name if any value in the collection is different than the ones in the ID token
  # if a record is not found, one is created in Identity collection
  Scenario: Search Identity by id property derived from the email in ID token
    Given headers {"Authorization":"","x-id-token":""}
<<<<<<< HEAD
        #Endpoint: /identity/init
    Given url '/identity/init'
    When method get
    Then status 200
      And match response == "#object"


  @ixm-web @localCheck
=======
    Given url '/ixm/identity/init'
    When method get
    Then status 200
      And match response.id == "#regexp ^[0-9a-f]{24}$"
      And match response.email == "#string"
      And match response.firstName == "#string"
      And match response.lastName == "#string"
      And match response.authRoles == "#array"
      And match response.authBuildingIds == "#array"
      And match response.authBuildings == "#array"
      And match response.preferences.prompts == "#array"
      And match response.organizationId == "#regexp ^[0-9a-f]{24}$"


  @ixm-web
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  # Endpoint: GET /identity
  # This endpoint is to Search & retrieve list of all identities
  Scenario: List All Identities
    Given headers {"Authorization":"","x-id-token":""}
    Given url '/identity'
    When method get
    Then status 200
      And match response ==
      """
      {
        "meta": "#object",
        "data": "#array"
      }
      """
      And match response.meta.total == "#number"
      And match response.meta.skip == "#number"
      And match response.meta.limit == "#number"

      And match response.data[0].id == "#regexp ^[0-9a-f]{24}$"
      And match response.data[0].email == "#string"
<<<<<<< HEAD
      And match response.data[0].fullName == "#string"
      # Note: firstName and lastName are optional fields
=======
      And match response.data[0].firstName == "#string"
      And match response.data[0].lastName == "#string"
      And match response.data[0].fullName == "#string"
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313

  @getPrompt
  # Endpoint: GET /identity/{identityId}/prompt
  # This endpoint is to retrieve list of all Prompts associated to an Identity
  Scenario: List All types of Prompts based on IdentityId
    Given headers {"Authorization":"","x-id-token":""}
<<<<<<< HEAD
    Given url '/identity/{identityId}/prompt' with path parameters {"identityId": "fbdeefae6bafc1a219988ed5"}
=======
    Given url '/identity/{identityId}/prompt' with path parameters {"identityId": "8b85faca8f8251b4fa06156f"}
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
    When method get
    Then status 200
    Then match response is array
      And match response[0].id == "#uuid"
      And match response[0].type == "#string"
      And match response[0].lastModifiedTs == "#date"
      And match response[0].buildingId == "#string"
      And match response[0].persona == "#string"
      And match response[0].content == "#string"
      And match response[0].schedule == "#string"

<<<<<<< HEAD
  @getPromptnegative
=======
  @getPromptnegative @get
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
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
      | fbdeefae6bafc1a219988ed56 |


<<<<<<< HEAD
  @bookmarkPrompt
=======
  @bookmarkPrompt @get
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  # Endpoint: POST /identity/{identityId}/prompt
  # This endpoint is to Bookmark Prompt associated to an Identity
  Scenario: Bookmark Prompt based on IdentityId
    Given headers {"Authorization": "", "x-id-token": ""}
<<<<<<< HEAD
    Given url '/identity/{identityId}/prompt' with path parameters {"identityId": "fbdeefae6bafc1a219988ed5"}
=======
    Given url '/identity/{identityId}/prompt' with path parameters {"identityId": "8b85faca8f8251b4fa06156f"}
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
    Given request
      """
      {
        "type": "BOOKMARKED",
        "buildingId": "<buildingId>",
        "persona": "<persona>",
        "content": "<content>"
      }
      """
    When method post
    Then status 201
      And match response ==
      """
      {
        "id": "#uuid",
        "type": "#string",
        "lastModifiedTs": "#date",
        "buildingId": "#string",
        "persona": "#string",
        "content": "#string"
      }
      """
      And match response.id == "#uuid"
      And match response.type == "BOOKMARKED"
      And match response.lastModifiedTs == "#date"
      And match response.buildingId == "<buildingId>"
      And match response.persona == "<persona>"
      And match response.content == "<content>"
    Examples:
      | buildingId | persona        | content                           |
      | LUK100002  | WORKPLACE_CARE | Point of contacts of the Building |


<<<<<<< HEAD
  @schedulePrompt
=======
  @schedulePrompt @get
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  # Endpoint: POST /identity/{identityId}/prompt
  # This endpoint is to schedule Prompt associated to an Identity
  Scenario: Schedule Prompt based on IdentityId
    Given headers {"Authorization": "", "x-id-token": ""}
<<<<<<< HEAD
    Given url '/identity/{identityId}/prompt' with path parameters {"identityId": "fbdeefae6bafc1a219988ed5"}
=======
    Given url '/identity/{identityId}/prompt' with path parameters {"identityId": "8b85faca8f8251b4fa06156f"}
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
    Given request
      """
      {
        "type": "SCHEDULED",
        "buildingId": "<buildingId>",
        "persona": "<persona>",
        "content": "<content>",
        "schedule": "FREQ=DAILY"
      }
      """
    When method post
    Then status 201
      And match response ==
      """
      {
        "id": "#uuid",
        "type": "#string",
        "lastModifiedTs": "#date",
        "buildingId": "#string",
        "persona": "#string",
        "content": "#string"
      }
      """
      And match response.id == "#uuid"
      And match response.type == "SCHEDULED"
      And match response.lastModifiedTs == "#date"
      And match response.buildingId == "<buildingId>"
      And match response.persona == "<persona>"
      And match response.content == "<content>"
    Examples:
      | buildingId | persona        | content                           |
      | LUK100002  | WORKPLACE_CARE | Point of contacts of the Building |


<<<<<<< HEAD
  @schedulePrompt @updatePrompt @deletePrompt
  # Endpoint: PUT /ixm/identity/{identityId}/prompt
=======
  @schedulePrompt @updatePrompt @deletePrompt @get
  # Endpoint: PUT /identity/{identityId}/prompt
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  # This endpoint is to update Prompt using id, associated to an Identity
  Scenario: Schedule Update and Delete Prompt based on IdentityId

    # First: Schedule the prompt
    Given headers {"Authorization": "", "x-id-token": ""}
<<<<<<< HEAD
    Given url '/identity/{identityId}/prompt' with path parameters {"identityId": "fbdeefae6bafc1a219988ed5"}
=======
    Given url '/identity/{identityId}/prompt' with path parameters {"identityId": "8b85faca8f8251b4fa06156f"}
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
    Given request
      """
      {
        "type": "SCHEDULED",
        "buildingId": "<buildingId>",
        "persona": "<persona>",
        "content": "<content>",
        "schedule": "<schedule>"
      }
      """
    When method post
    Then status 201
      And match response.id == "#uuid"
      And match response.type == "SCHEDULED"
      And capture def promptId = response.id

    # Then: Update the prompt using the stored ID
    Given headers {"Authorization": "", "x-id-token": ""}
<<<<<<< HEAD
    Given url '/identity/{identityId}/prompt' with path parameters {"identityId": "fbdeefae6bafc1a219988ed5"}
=======
    Given url '/identity/{identityId}/prompt' with path parameters {"identityId": "8b85faca8f8251b4fa06156f"}
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
    Given request with variables
      """
      {
        "id": "$promptId",
        "type": "SCHEDULED",
        "buildingId": "<buildingId>",
        "persona": "<persona>",
        "content": "<updatedContent>",
        "schedule": "<updatedSchedule>"
      }
      """
    When method put
    Then status 200
      And match response ==
      """
      {
        "id": "#uuid",
        "type": "#string",
        "lastModifiedTs": "#date",
        "buildingId": "#string",
        "persona": "#string",
        "content": "#string",
        "schedule": "#string"
      }
      """
      And match response.id == "$promptId"
      And match response.type == "SCHEDULED"
      And match response.lastModifiedTs == "#date"
      And match response.buildingId == "<buildingId>"
      And match response.persona == "<persona>"
      And match response.content == "<updatedContent>"
      And match response.schedule == "<updatedSchedule>"

    # Then: Delete the prompt using the stored ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/identity/{identityId}/prompt/{promptId}' with path parameters {"identityId": "fbdeefae6bafc1a219988ed5", "promptId": "$promptId"}
    When method delete
    Then status 204
    Examples:
      | buildingId | persona        | content                           | schedule    | updatedContent                   | updatedSchedule |
      | LUK100002  | WORKPLACE_CARE | Point of contacts of the Building | FREQ=WEEKLY | how many visitors arriving today | FREQ=MONTHLY    |

<<<<<<< HEAD
  @get_allOrg_details
  # Endpoint: GET /organization
=======
  @get_allOrg_details @get
  # Endpoint: GET /ixm/organization
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  # This endpoint is to get All Organization details
  Scenario: Get All Organization details
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/organization'
    When method get
    Then status 200

<<<<<<< HEAD
  @get_org_details_byOrgId
=======
  @get_org_details_byOrgId @get
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  # Endpoint: GET /organization/{organizationId}
  # This endpoint is to get Organization details by organizationId
  Scenario: Get Organization details by organizationId
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/organization/{organizationId}' with path parameters {"organizationId": "<organizationId>"}
    When method get
    Then status 200
      And match response ==
      """
      {
        "id": "#string",
        "alternateId": "#string",
        "name": "#string",
        "type": "#string",
        "tenantId": "#string",
        "audit": {
          "createdBy": "#string",
          "createdTs": "#date",
          "lastModifiedBy": "#string",
          "lastModifiedTs": "#date"
        }
      }
      """
    Examples:
      | organizationId           |
<<<<<<< HEAD
      | 67613c760d3e7b682ff2dd1f |


  @update_org_details_byOrgId
  # Endpoint: UPDATE /ixm/organization/{organizationId}
  # This endpoint is to update Organization details by organizationId
  Scenario: Update Organization details by organizationId
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/organization/{organizationId}' with path parameters {"organizationId": "<organizationId>"}
    Given request
      """
      {
        "alternateId": "<alternateId>",
        "name": "<name>",
        "type": "<type>",
        "tenantId": "<tenantId>"
      }
      """
    When method put
    Then status 200
      And match response ==
      """
      {
        "id": "#string",
        "alternateId": "#string",
        "name": "#string",
        "type": "#string",
        "tenantId": "#string",
        "audit": {
          "createdBy": "#string",
          "createdTs": "#date",
          "lastModifiedBy": "#string",
          "lastModifiedTs": "#date"
        }
      }
      """
      And match response.id == "<organizationId>"
      And match response.alternateId == "<alternateId>"
      And match response.name == "<name>"
      And match response.type == "<type>"
    Examples:
      | organizationId           | alternateId | name          | type    |
      | 67613c760d3e7b682ff2dd1f | US          | United States | COUNTRY |

  @updateRecertifier_byOrgId
  # Endpoint: UPDATE /ixm/organization/{organizationId}/recertifier
=======
      #| 67b70167901e9a67bc3baed5 |
      | 67613c760d3e7b682ff2dd1f |


  # @update_org_details_byOrgId
  # # Endpoint: UPDATE /organization/{organizationId}
  # # This endpoint is to update Organization details by organizationId
  # Scenario: Update Organization details by organizationId
  #   Given headers {"Authorization": "", "x-id-token": ""}
  #   Given url '/organization/{organizationId}' with path parameters {"organizationId": "<organizationId>"}
  #   Given request
  #     """
  #     {
  #       "alternateId": "<alternateId>",
  #       "name": "<name>",
  #       "type": "<type>",
  #       "tenantId": "<tenantId>"
  #     }
  #     """
  #   When method put
  #   Then status 200
  #     And match response ==
  #     """
  #     {
  #       "id": "#string",
  #       "alternateId": "#string",
  #       "name": "#string",
  #       "type": "#string",
  #       "tenantId": "#string",
  #       "audit": {
  #         "createdBy": "#string",
  #         "createdTs": "#date",
  #         "lastModifiedBy": "#string",
  #         "lastModifiedTs": "#date"
  #       }
  #     }
  #     """
  #     And match response.id == "<organizationId>"
  #     And match response.alternateId == "<alternateId>"
  #     And match response.name == "<name>"
  #     And match response.type == "<type>"
  #   Examples:
  #     | organizationId           | alternateId | name          | type    |
  #     | 67613c760d3e7b682ff2dd1f | US          | United States | COUNTRY |


  @updateRecertifier_byOrgId @get
  # Endpoint: UPDATE /organization/{organizationId}/recertifier
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  # This endpoint is to update recertifier by organizationId
  Scenario: Update recertifier by organizationId
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/organization/{organizationId}/recertifier' with path parameters {"organizationId": "<organizationId>"}
    Given request
      """
      {
        "identityId": "<identityId>",
        "email": "<email>",
        "firstName": "<firstName>",
        "lastName": "<lastName>"
      }
      """
    When method put
    Then status 200
      And match response ==
      """
      {
        "id": "#string",
        "alternateId": "#string",
        "name": "#string",
        "type": "#string",
        "tenantId": "#string",
        "recertifier": {
          "identityId": "#string",
          "email": "#string",
          "firstName": "#string",
          "lastName": "#string"
        },
        "audit": {
          "createdBy": "#string",
          "createdTs": "#date",
          "lastModifiedBy": "#string",
          "lastModifiedTs": "#date"
        }
      }
      """
      And match response.id == "<organizationId>"
      And match response.recertifier.identityId == "<identityId>"
      And match response.recertifier.email == "<email>"
      And match response.recertifier.firstName == "<firstName>"
      And match response.recertifier.lastName == "<lastName>"
    Examples:
      | organizationId           | email              | firstName | lastName | identityId               |
      | 6793469ce0e6026f78c37115 | host.test@cbre.com | Host      | Test     | fbdeefae6bafc1a219988ed5 |
<<<<<<< HEAD
=======
  # 67b70167901e9a67bc3baed5

  #********** IDENTITY DETAILS  **********

  @get_Identity_details_byIdentityId @get @toDebug
  # Endpoint: GET /identity/{identityId}
  # This endpoint is to get Identity details by identityId
  Scenario: Get identity details by identityId
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/identity/{identityId}' with path parameters {"identityId": "<identityId>"}
    When method get
    Then status 200
      And match response == ixm/location/identity.json

    Examples:
      | identityId               |
      | fbdeefae6bafc1a219988ed5 |

  @updatepreferences_byidentityId
  # Endpoint: UPDATE /identity/{identityId}/preferences
  # This endpoint is to update identity preferences by identityId
  Scenario: Update identity preferences by identityId
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/identity/{identityId}/preferences' with path parameters {"identityId": "<identityId>"}
    Given request with variables
      """
      {
        "defaultBuildingId": "<buildingId>",
        "temperatureUnit": "<temperatureUnit>",
        "subscriptions": {
          "dailySummaryByEmail": "<dailySummaryByEmail>"
        },
        "isOnBoarded": true
      }
      """
    When method put
    Then status 200
      And match response == ixm/location/identity.json
      And match response.id == "<identityId>"
      And match response.preferences.defaultBuildingId == "<buildingId>"
      And match response.preferences.temperatureUnit == "<temperatureUnit>"
      And match response.preferences.subscriptions.dailySummaryByEmail == "#boolean"
    Examples:
      | identityId               | buildingId | temperatureUnit | dailySummaryByEmail |
      | fbdeefae6bafc1a219988ed5 | LUS140664  | F               | false               |
      | fbdeefae6bafc1a219988ed5 | LUK100002  | C               | true                |


  @updateauthRoles_byidentityId
  # Endpoint: UPDATE /identity/{identityId}/authRoles
  # This endpoint is to update identity auth roles by identityId
  Scenario: Update identity auth roles by identityId
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/identity/{identityId}/authRoles' with path parameters {"identityId": "<identityId>"}
    Given request ["<role>"]
    When method put
    Then status 200
      And match response.id == "<identityId>"
      And match response.authRoles[0] == "<role>"
    Examples:
      | identityId               | role  |
      | 8b85faca8f8251b4fa06156f | user  |
      | 8b85faca8f8251b4fa06156f | admin |
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
