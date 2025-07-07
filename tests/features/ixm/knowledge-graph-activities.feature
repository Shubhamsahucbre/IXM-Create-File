Feature: Validate GET /knowledge-graph/activities API
 
  @ixm @ixm-717 @happy-path @valid-response
  Scenario: Validate successful response for valid buildingId and time range
    Given url '/knowledge-graph/activities' with query parameters {"buildingId": "LUS140664", "from": "2025-06-10T06:00:00.000Z", "to": "2025-06-10T23:59:59.999Z"}
    When method GET
    Then status 200
    And match response.meta.total == "#number"
    And match response.data[0].id == "#notnull"
    And match response.data[0].type == "#string"
    And match response.data[0].buildingId == "LUS140664"
    And match response.data[0].startTime == "#date"
    And match response.data[0].endTime == "#date"
 
  @ixm @ixm-717 @negative @location-building-fields-missing
  Scenario: Validate error response for missing required fields
    Given url '/knowledge-graph/activities' with query parameters {"from": "2025-02-19T06:00:00.000Z", "to": "2025-02-20T05:59:59.999Z"}
    When method GET
    Then status 400
    And match response == { "message": ": At least one of the fields from locationId, buildingId and floorId is required" }
    Then response contains text "locationId, buildingId and floorId is required"
 
  @ixm @ixm-717 @negative @dates-missing
  Scenario: Validate error response for missing startTime and endTime
    Given url '/knowledge-graph/activities' with query parameters {"buildingId": "LUS140664"}
    When method GET
    Then status 400
    Then response contains text '{"message":"to: must not be null, from: must not be null"}'
 
  @ixm @ixm-717 @business-logic @fields-check
  Scenario: Validate presence of important fields in activities
    Given url '/knowledge-graph/activities' with query parameters { "buildingId": "LUS140664", "from": "2025-06-18T00:00:00.000Z", "to": "2025-06-18T23:59:59.999Z"}
    When method GET
    Then status 200
    And match response.data[0].title == '#string'
    And match response.data[0].people[0].type == '#string'
    And match response.data[0].people[0].email == '#string'