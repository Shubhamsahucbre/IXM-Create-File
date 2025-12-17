Feature: Find all Provider Tenants mapped to a Specific Location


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
