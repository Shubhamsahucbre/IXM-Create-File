Feature: Person Service


@ixm-web
# Endpoint: GET /identity/init
# This endpoint is called by frontend when users access the IXM frontend platform
# First the API searches if record exists in Identity collection, using the id property derived from the email in ID token:
# if a record is found, we update the the firstName, lastName , and name if any value in the collection is different than the ones in the ID token
# if a record is not found, one is created in Identity collection
Scenario: Search Identity by id property derived from the email in ID token
    Given headers {"Content-Type": "application/json","Authorization":"","x-id-token":""}
    Given url '/ixm/identity/init'
    When method get
    Then status 200
    And match response == 
      """
      {
        "meta": "#object",
        "data": "#array"
      }
      """
      And match response[0].id == "#regexp ^[0-9a-f]{24}$"
      And match response[0].email == "#string"
      And match response[0].firstName == "#string"
      And match response[0].lastName == "#string"
      And match response[0].authRoles == "#array"
      And match response[0].organizationId == "#regexp ^[0-9a-f]{24}$"


@ixm-web
# Endpoint: GET /identity
# This endpoint is to Search & retrieve list of all identities
Scenario: List All Identities
    Given headers {"Content-Type": "application/json","Authorization":"","x-id-token":""}
    Given url '/ixm/identity'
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
      And match response.data[0].name == "#string"
      And match response.data[0].parentId == "#string"
      And match response.data[0].type == "#string"
      And match response.data[0].tenantId == "#string"
      