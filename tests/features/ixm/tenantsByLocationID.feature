Feature: Find all Provider Tenants mapped to a Specific Location


@ixm-web
Scenario: Get all Provider Tenants mapped to a Specific Valid Location
    Given url '/ixm/location/LGB109186/tenant'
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
    Given url '/ixm/location/LGB109186/tenant'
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
    Given url '/ixm/location/LGB109186/tenant'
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
