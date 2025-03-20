Feature: Validate GET /knowledge-graph/locations/{buildingId}/daily-summary API
 
  @ixm @ixm-784 @dailySummary @validResponseDailySummary
  Scenario: Validate successful response for valid buildingId and date
    Given url '/knowledge-graph/locations/LUS140664/daily-summary' with query parameters { "date": "2025-02-22" }
    When method GET
    Then status 200
    Then response contains text "Weather"
    Then response contains text "Occupancy Details"
    Then response contains text "Activities"
 
  @ixm @ixm-784 @dailySummary @errorResponse
  Scenario: Validate error response for missing date parameter
    Given url '/knowledge-graph/locations/LUS140664/daily-summary'
    When method GET
    Then status 200
    Then response contains text "Hello, We are looking forward to an interesting day"
 
  @ixm @ixm-784 @dailySummary @errorResponse
  Scenario: Validate error response for invalid buildingId
    Given url '/knowledge-graph/locations/INVALID_ID/daily-summary' with query parameters { "date": "2025-02-22" }
    When method GET
    Then status 404

  @ixm @ixm-784 @dailySummary @invalidDate
  Scenario Outline: Validate error response for invalid date format
    Given url '/knowledge-graph/locations/LUS140664/daily-summary' with query parameters { "date": "<date>" }
    When method GET
    Then status 400
    Then response contains text "Invalid date format. Use ISO format (YYYY-MM-DD)"

    Examples:
      | date          |
      | ' '           |
      | 2025-02-223   |
      | 2025/02/22    |
      | 22-02-2025    |
      | February 22, 2025 |
      | February 22, 202556 |

 
  @ixm @ixm-784 @dailySummary @responseStructure
  Scenario: Validate response structure for daily summary data
    Given url '/knowledge-graph/locations/LUS140664/daily-summary' with query parameters { "date": "2025-02-22" }
    When method GET
    Then status 200
    And match response.id == "#string"
    And match response.buildingId == "#string"
    And match response.date == "#string"
    Then response contains text "Weather"
    Then response contains text "Occupancy Details"
    Then response contains text "Activities"
 
  @ixm @ixm-784 @dailySummary @occupancyValidation
  Scenario: Validate occupancy details in the response
    Given url '/knowledge-graph/locations/LUS140664/daily-summary' with query parameters { "date": "2025-02-22" }
    When method GET
    Then status 200
    Then response contains text "Occupancy Details"
    Then response contains text "forecasted to be"
    Then response contains text "people"
 
  @ixm @ixm-784 @dailySummary @activityValidation
  Scenario: Validate activities section in the response
    Given url '/knowledge-graph/locations/LUS140664/daily-summary' with query parameters { "date": "2025-02-22" }
    When method GET
    Then status 200
    Then response contains text "Activities"
    Then response contains text "Catering"
    Then response contains text "Visitor"
    Then response contains text "Event"
 
  @ixm @ixm-784 @dailySummary @weatherValidation
  Scenario: Validate weather details in the response
    Given url '/knowledge-graph/locations/LUS140664/daily-summary' with query parameters { "date": "2025-02-22" }
    When method GET
    Then status 200
    Then response contains text "Weather"
    Then response contains text "Sunny but chilly"
    Then response contains text "high of"
    Then response contains text "low of"
    Then response contains text "Real feel temperatures"



#Feature: Validate GET /ixm/knowledge-graph/activities/count API

@ixm @ixm-784 @activitiesCount1 @responseStructure
  Scenario: Validate response structure for activities count data
    Given url 'https://api-dev.cbrehost.com/ixm/knowledge-graph/activities/count' with query parameters { "buildingId": "LUS140664", "from": "2025-02-22T06:00:00.000Z", "to": "2025-02-23T05:59:59.999Z", "interval": 60 }
    When method GET
    Then status 200
    And match response.active_over_time[0].from == "#date" 
    And match response.active_over_time[0].to == "#date"
    And match response.active_over_time[0].countByActivity.VISITOR == "#number"
    And match response.active_over_time[0].countByActivity.CATERING_ORDER == "#number"
    And match response.active_over_time[0].countByActivity.EVENT == "#number"
    And match response.start_over_time[0].from == "#date"
    And match response.start_over_time[0].to == "#date"
    And match response.start_over_time[0].countByActivity.VISITOR == "#number"
    And match response.start_over_time[0].countByActivity.CATERING_ORDER == "#number"
    And match response.start_over_time[0].countByActivity.EVENT == "#number"


  @ixm @ixm-784 @activitiesCount2 @responseTime
  Scenario: Validate response time for activities count API
    Given url 'https://api-dev.cbrehost.com/ixm/knowledge-graph/activities/count' with query parameters { "buildingId": "LUS140664", "from": "2025-02-22T06:00:00.000Z", "to": "2025-02-23T05:59:59.999Z", "interval": 60 }
    When method GET
    Then status 200
    And response time <= 20000