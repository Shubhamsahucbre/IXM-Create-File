Feature: Validate GET /knowledge-graph/locations/{buildingId}/daily-summary API
<<<<<<< HEAD
 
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
 
  @ixm @ixm-784 @dailySummary @errorResponse
  Scenario: Validate error response for invalid buildingId
    Given url '/knowledge-graph/locations/INVALID_ID/daily-summary' with query parameters { "date": "2025-02-22" }
    When method GET
    Then status 204
=======
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313

  @getDailySummary
  Scenario: Validate successful response for valid buildingId and date
    Given url '/knowledge-graph/locations/<buildingId>/daily-summary' with query parameters { "date": "<date>" }
    When method GET
    Then status 200
      And match response.id == "#string"
      And match response.buildingId == "#string"
      And match response.date == "#string"
    Then response contains text "Weather Forecast"
    Then response contains text "Activities"
    Then response contains text "Reservations"
    Then response contains text "Catering"
    Then response contains text "Visitors"
    Then response contains text "Events"
    Examples:
      | buildingId | date       |
      | LUS140664  | 2025-11-18 |

  @dailySummaryinvalidBuildingId
  Scenario: Validate response code for invalid buildingId
    Given url '/knowledge-graph/locations/<buildingId>/daily-summary' with query parameters { "date": "<date>" }
    When method GET
    Then status 204
    Examples:
      | buildingId | date       |
      | INVALID_ID | 2025-11-18 |

  @dailySummaryinvalidDate
  Scenario Outline: Validate error response for invalid date format
    Given url '/knowledge-graph/locations/<buildingId>/daily-summary' with query parameters { "date": "<date>" }
    When method GET
    Then status 400
    Then response contains text "Invalid date format. Use ISO format (YYYY-MM-DD)"

    Examples:
      | date                | buildingId |
      | ' '                 | LUS140664  |
      | 2025-02-223         | LUS140664  |
      | 2025/02/22          | LUS140664  |
      | 22-02-2025          | LUS140664  |
      | February 22, 2025   | LUS140664  |
      | February 22, 202556 | LUS140664  |

  @getLocationbyId @buildingId
  Scenario: Validate successful response for valid Location by ID
    Given url '/knowledge-graph/locations/<locationId>'
    When method GET
    Then status 200
      And match response ==
      """
      {
        "id": "#string",
        "name": "#string",
        "type": "#string",
        "function": "#string",
        "floorId": "#null",
        "buildingId": "#string"
      }
      """
      And match response.id == "#string"
      And match response.buildingId == "#string"
      And match response.name == "#string"
      And match response.type == "#string"
      # Verify required fields are not empty
      And match response.id != ""
      And match response.name != ""
      And match response.type != ""

    Examples:
      | Level      | locationId |
      | buildingId | LUK100002  |

  @getLocationbyId @floorId @roomId
  Scenario: Validate successful response for valid Location by ID
    Given url '/knowledge-graph/locations/<locationId>'
    When method GET
    Then status 200
      And match response ==
      """
      {
        "id": "#string",
        "name": "#string",
        "type": "#string",
        "function": "#string",
        "floorId": "#string",
        "buildingId": "#string"
      }
      """
      And match response.id == "#string"
      And match response.buildingId == "#string"
      And match response.name == "#string"
      And match response.type == "#string"
      # Verify required fields are not empty
      And match response.id != ""
      And match response.name != ""
      And match response.type != ""

    Examples:
      | Level   | locationId |
      | floorId | LUK100009  |
      | roomId  | LUK100020  |


  @searchLocations
  Scenario: Search a location with different query parameters
    Given url '/knowledge-graph/locations' with query parameters { "buildingId": "<buildingId>", "type": "<type>", "name": "<name>" }
    When method GET
    Then status 200
      And match response.data[0] ==
      """
      {
        "id": "#string",
        "name": "#string",
        "type": "#string",
        "function": "#string",
        "floorId": "#string",
        "buildingId": "#string"
      }
      """
      And match response.data[0].buildingId == "<buildingId>"
      And match response.data[0].type == "<type>"

    Examples:
      | Test case           | buildingId | type  | name                     |
      | Full match          | LUK100002  | Room  | West Wing Innovation Lab |
      | Partial match       | LUK100002  | Room  | West Wing                |
      | Partial match       | LUK100002  | Room  | Cube 7.                  |
      | Partial floor match | LUK100002  | Floor | Floor                    |
  #| Partial building match | LUK100002  | Building | House                    |

  @occupancyForecast
  Scenario: Search a location with different query parameters
    Given url '/knowledge-graph/locations/{locationId}/occupancy-forecast' with path parameters { "locationId": "<locationId>" }
    When method GET
    Then status 200
      And match response.forecasts.length == 6
    Examples:
      | locationId |
      | LUK100002  |
      | LUS140664  |

  @occupancyForecast @invalidStartDate
  Scenario: Search a location with different query parameters
    Given endpoint '/knowledge-graph/locations/{locationId}/occupancy-forecast' with path parameters { "locationId": "<locationId>" } and query parameters { "startDate": "<startDate>" }
    When method GET
<<<<<<< HEAD
    Then status 404


  @ixm @ixm-784 @activitiesCount2 @responseTime
  Scenario: Validate response time for activities count API
    Given url 'https://api-dev.cbrehost.com/ixm/knowledge-graph/activities/count' with query parameters { "buildingId": "LUS140664", "from": "2025-02-22T06:00:00.000Z", "to": "2025-02-23T05:59:59.999Z", "interval": 60 }
    When method GET
    Then status 404
=======
    Then status 400
      And response contains text "Invalid date format"
    Examples:
      | locationId | startDate  |
      | LUK100002  | 22-02-2025 |
      | LUS140664  | 22-02-2025 |
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
