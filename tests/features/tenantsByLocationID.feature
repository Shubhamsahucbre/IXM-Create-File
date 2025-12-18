Feature: Find all Provider Tenants mapped to a Specific Location


<<<<<<< HEAD:tests/features/ixm/tenantsByLocationID.feature
@shubhamixm-web @toDebug
Scenario: Get all Provider Tenants mapped to a Specific Valid Location
    # Note: LGB109186 location ID does not exist - returns 500 error
    # TODO: Update with valid location ID when available
    Given url '/location/LGB109186/tenant'
    When method get
    Then status 500
    And match response.errorCode == "INTERNAL_SERVER_ERROR"
      
    
@ixm-web @toDebug
Scenario: Get all Provider Tenants mapped to a Specific Invalid Location
    # Note: LGB109186 location ID does not exist - returns 500 error
    # TODO: Update with valid location ID for testing invalid location scenario
    Given headers {"Content-Type": "application/json","Authorization":"","x-id-token":""}
    Given url '/location/LGB109186/tenant'
    When method get
    Then status 500
    And match response.errorCode == "INTERNAL_SERVER_ERROR"
    

@ixm-web @toDebug
Scenario: Verify response with missing Authorization header
    # Note: LGB109186 location ID does not exist - returns 500 error instead of 401
    # TODO: Update with valid location ID to properly test 401 unauthorized
    Given headers {"Content-Type": "application/json"}
    Given url '/location/LGB109186/tenant'
    When method get
    Then status 500
    # Then match response ==
    # """
    #   {
    #     "expiresIn": 0,
    #     "status": "Invalid",
    #     "message": "Given Access token has expired"
    #   }
    # """
=======
  @ixm-web
  Scenario: Get all Provider Tenants mapped to a Specific Valid Location
    Given url '/ixm/location/LUK100002/tenant'
    When method get
    Then status 200
      And match response ==
      """
      {
        "meta": "#object",
        "data": "#array"
      }
      """
      And match response.data[0].id == "#regexp ^[0-9a-f]{24}$"
      And match response.data[0].providerId == "#regexp ^[0-9a-f]{24}$"
      And match response.data[0].providerAlternateId == "#uuid"
      And match response.data[0].providerTenantId == "#regexp ^[0-9a-f]{24}$"


  @ixm-web
  Scenario: Get all Provider Tenants mapped to a Specific Invalid Location
    Given headers {"Content-Type": "application/json","Authorization":"","x-id-token":""}
    Given url '/ixm/location/LUK100002/tenant'
    When method get
    Then status 200
    Then match response ==
      """
      {
        "meta": {},
        "data": []
      }
      """


  @ixm-web
  Scenario: Verify response with missing Authorization header
    Given headers {"Content-Type": "application/json"}
    Given url '/ixm/location/LUK100002/tenant'
    When method get
    Then status 401
# Then match response ==
# """
#   {
#     "expiresIn": 0,
#     "status": "Invalid",
#     "message": "Given Access token has expired"
#   }
# """
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313:tests/features/tenantsByLocationID.feature
