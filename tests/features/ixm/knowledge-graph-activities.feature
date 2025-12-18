Feature: Validate GET /knowledge-graph/activities API

  @ixm @ixm-717 @happy-path @valid-response
  Scenario: Validate successful response for valid buildingId and time range
    Given url '/knowledge-graph/activities' with query parameters {"buildingId": "LUS140664", "from": "2025-06-10T06:00:00.000Z", "to": "2025-06-10T23:59:59.999Z"}
    When method GET
    Then status 200
<<<<<<< HEAD
    And match response.meta.total == "#number"
    And match response.data[0].id == "#string"
    And match response.data[0].type == "#string"
    And match response.data[0].buildingId == "LUS140664"
    And match response.data[0].startTime == "#date"
    And match response.data[0].endTime == "#date"
 
=======
      And match response.meta.total == "#number"
      And match response.data[0].id == "#notnull"
      And match response.data[0].type == "#string"
      And match response.data[0].buildingId == "LUS140664"
      And match response.data[0].startTime == "#date"
      And match response.data[0].endTime == "#date"

>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  @ixm @ixm-717 @negative @location-building-fields-missing
  Scenario: Validate error response for missing required fields
    Given url '/knowledge-graph/activities' with query parameters {"from": "2025-02-19T06:00:00.000Z", "to": "2025-02-20T05:59:59.999Z"}
    When method GET
    Then status 400
<<<<<<< HEAD
 
=======
      And match response == { "message": ": At least one of the fields from locationId, buildingId and floorId is required" }
    Then response contains text "locationId, buildingId and floorId is required"

>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  @ixm @ixm-717 @negative @dates-missing
  Scenario: Validate error response for missing startTime and endTime
    Given url '/knowledge-graph/activities' with query parameters {"buildingId": "LUS140664"}
    When method GET
    Then status 400
<<<<<<< HEAD
 
=======
    Then response contains text '{"message":"to: must not be null, from: must not be null"}'

>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  @ixm @ixm-717 @business-logic @fields-check
  Scenario: Validate presence of important fields in activities
    Given url '/knowledge-graph/activities' with query parameters { "buildingId": "LUS140664", "from": "2025-06-18T00:00:00.000Z", "to": "2025-06-18T23:59:59.999Z"}
    When method GET
    Then status 200
<<<<<<< HEAD
    And match response.data[0].title == '#string'
    And match response.data[0].people[0].type == '#string'
    And match response.data[0].people[0].email == '#string'
=======
      And match response.data[0].title == '#string'
      And match response.data[0].people[0].type == '#string'
      And match response.data[0].people[0].email == '#string'

  @negative  @date-range-validation
  Scenario: Get activities with from date after to date
    Given url '/knowledge-graph/activities' with query parameters { "buildingId": "LUS140664", "from": "2025-06-18T23:59:59.999Z", "to": "2025-06-17T00:00:00.000Z"}
    When method GET
    Then status 400
      And match response == { "message": "Invalid date range" }

  @negative  @getactivities-Invalid-date-format
  Scenario: Get activities with invalid date format
    Given url '/knowledge-graph/activities' with query parameters { "buildingId": "LUS140664", "from": "2025-06-17", "to": "2025-06-17"}
    When method GET
    Then status 400
      And response contains text "from: Invalid datetime format. Expected: yyyy-MM-dd'T'HH:mm:ss.SSS'Z', to: Invalid datetime format. Expected: yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"

  @negative @invalid-activity-id
  Scenario: Fetch activity with non-existent ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities/non-existent-id-12345'
    When method GET
    Then status 404
      And response contains text "Activity with id non-existent-id-12345 not found"

  # *************** Persona Summary Scenarios ***************

  @GetPersonaSummary
  Scenario: Get Persona Summary
    Given url '/knowledge-graph/activities/persona-summary' with query parameters {"buildingId": "<buildingId>", "persona": "<persona>", "date": "<date>"}
    When method GET
    Then status 200
      And response contains text "<type>"
    Examples:
      | buildingId | persona        | date       | type            |
      | LUK100002  | WORKPLACE_CARE | 2025-12-09 | daily summary   |
      | LUK100002  | MEETING_EVENTS | 2025-12-09 | events          |
      | LUK100002  | FOOD_BEVERAGE  | 2025-12-09 | Food & Beverage |
      | LUK100002  | RECEPTION      | 2025-12-09 | reception       |

  @GetPersonaSummary @negative @invalid-persona
  Scenario: Get Persona Summary
    Given url '/knowledge-graph/activities/persona-summary' with query parameters {"buildingId": "<buildingId>", "persona": "<persona>", "date": "<date>"}
    When method GET
    Then status 400
    Then response contains text '{"message":"Invalid persona: Test123"}'
    Examples:
      | buildingId | persona | date       |
      | LUK100002  | Test123 | 2025-12-09 |

  @GetPersonaSummary @negative @without-persona
  Scenario: Get Persona Summary
    Given url '/knowledge-graph/activities/persona-summary' with query parameters {"buildingId": "<buildingId>", "date": "<date>"}
    When method GET
    Then status 400
    Then response contains text '{"message":"Invalid persona: null"}'
    Examples:
      | buildingId | date       |
      | LUK100002  | 2025-12-09 |

  @GetPersonaSummary @Invalid-date-format
  Scenario: Get Persona Summary
    Given url '/knowledge-graph/activities/persona-summary' with query parameters {"buildingId": "<buildingId>", "persona": "<persona>", "date": "<date>"}
    When method GET
    Then status 400
    Then response contains text '{"message":"Invalid date format. Expected: YYYY-MM-DD"}'
    Examples:
      | buildingId | persona        | date       | type        |
      | LUK100002  | WORKPLACE_CARE | 13-11-2025 | reservation |

  #***************** Service Request Count Scenarios ***************

  @GetServiceRequestCount
  Scenario: Get Service Request Count
    Given url '/knowledge-graph/activities/service-requests/count' with query parameters {"buildingId": "<buildingId>"}
    When method GET
    Then status 200
    Then match response.count >= 0
    Examples:
      | buildingId |
      | LUS140664  |
      | LUK100002  |

  #***************** Catering Activity Scenarios ***************

  @createCateringActivity @fetchCateringActivity @deleteCateringActivity
  # Endpoint: POST /create catering activity
  # This create fetch and Delete catering activities scenario
  Scenario: Create fetch and Delete Catering activities

    # First: Create the Catering Activity
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities'
    Given request with variables
      """
      {
        "type": "CATERING_ORDER",
        "orderNumber": "order name123",
        "vendorName": "vendor name456",
        "locations": [
          {
            "id": "LUK100081",
            "name": "Cube 2.15"
          }
        ],
        "description": "<p>test notes</p>",
        "startTime": "<startTime>",
        "people": [
          {
            "type": "organizer",
            "name": "balasabareesh nayakanti",
            "email": "nayakanti.balasabareesh@cbre.com"
          }
        ],
        "title": "balasabareesh nayakanti",
        "menuItems": [
          {
            "name": "menu1, menu2, menu3, menu4",
            "type": "Food",
            "quantity": 3
          }
        ]
      }
      """
    When method post
    Then status 200
      And capture def cateringId = response.id

    # Second: Fetch the Catering Activity by id
    Given url '/knowledge-graph/activities/{cateringId}' with path parameters {"cateringId": "$cateringId"}
    When method GET
    Then status 200
      And match response.id == "$cateringId"
      And match response.type == "CATERING_ORDER"
      And match response.people is array
      And match response.people[0].type == "organizer"
      And match response.people[0].name == "balasabareesh nayakanti"
      And match response.people[0].email == "nayakanti.balasabareesh@cbre.com"
      And match response.title == "balasabareesh nayakanti"
      And match response.items is array
      And match response.items[0].name == "menu1, menu2, menu3, menu4"
      And match response.items[0].type == "Food"
      And match response.items[0].qty == 3
      And match response.locations is array

    # Then: Delete the catering activity using the stored ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities/{cateringId}' with path parameters {"cateringId": "$cateringId"}
    When method delete
    Then status 204

    Examples:
      | startTime                |
      | 2025-11-18T19:35:00.000Z |

  @createCateringMandatoryFields
  # Endpoint: POST /create catering activity with only mandatory fields
  # This create catering activity with only mandatory fields
  Scenario: Create catering activity with only mandatory fields

    # First: Create the Catering Activity
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities'
    Given request with variables
      """
      {
        "type": "CATERING_ORDER",
        "locations": [
          {
            "id": "LUK100081",
            "name": "Cube 2.15"
          }
        ],
        "startTime": "<startTime>",
        "people": [
          {
            "type": "organizer",
            "name": "balasabareesh nayakanti"
          }
        ],
        "title": "balasabareesh nayakanti"
      }
      """
    When method post
    Then status 200
      And capture def cateringId = response.id
    # Second: Fetch the Catering Activity by id
    Given url '/knowledge-graph/activities/{cateringId}' with path parameters {"cateringId": "$cateringId"}
    When method GET
    Then status 200
      And match response.id == "$cateringId"
      And match response.type == "CATERING_ORDER"
      And match response.people is array
      And match response.people[0].type == "organizer"
      And match response.people[0].name == "balasabareesh nayakanti"
      #And match response.people[0].email == "nayakanti.balasabareesh@cbre.com"
      And match response.title == "balasabareesh nayakanti"

    Examples:
      | startTime                |
      | 2025-11-18T19:35:00.000Z |

  @negative @Catering-missing-mandatory-fields
  Scenario: Create catering activity with missing mandatory fields
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities'
    Given request with variables
      """
      <request_body>
      """
    When method post
    Then status 400
      And response contains text "<error_message>"

    Examples:
      | field                  | request_body                                                                                                                                                                                                                                                                                                                                                                                                                              | error_message                                                                        |
      | type                   | { "orderNumber": "order name", "vendorName": "vendor name", "locations": [ { "id": "LUK100081", "name": "Cube 2.15" } ], "description": "<p>test notes</p>", "startTime": "2025-11-14T16:35:00.000Z", "people": [ { "type": "organizer", "id": "", "name": "balasabareesh nayakanti", "email": "" } ], "title": "balasabareesh nayakanti", "menuItems": [ { "name": "menu1 menu2 menu3", "type": "", "quantity": 1 } ] }                  | type: must not be null                                                               |
      | locations              | { "orderNumber": "order name", "vendorName": "vendor name", "description": "<p>test notes</p>", "startTime": "2025-11-14T16:35:00.000Z", "people": [ { "type": "organizer", "id": "", "name": "balasabareesh nayakanti", "email": "" } ], "title": "balasabareesh nayakanti", "type": "CATERING_ORDER", "menuItems": [ { "name": "menu1 menu2 menu3", "type": "", "quantity": 1 } ] }                                                     | locations: must not be empty                                                         |
      | startTime              | { "orderNumber": "order name", "vendorName": "vendor name", "locations": [ { "id": "LUK100081", "name": "Cube 2.15" } ], "description": "<p>test notes</p>", "people": [ { "type": "organizer", "id": "", "name": "balasabareesh nayakanti", "email": "" } ], "title": "balasabareesh nayakanti", "type": "CATERING_ORDER", "menuItems": [ { "name": "menu1 menu2 menu3", "type": "", "quantity": 1 } ] }                                 | startTime: must not be null                                                          |
      | people                 | { "orderNumber": "order name", "vendorName": "vendor name", "locations": [ { "id": "LUK100081", "name": "Cube 2.15" } ], "description": "<p>test notes</p>", "startTime": "2025-11-14T16:35:00.000Z", "title": "balasabareesh nayakanti", "type": "CATERING_ORDER", "menuItems": [ { "name": "menu1 menu2 menu3", "type": "", "quantity": 1 } ] }                                                                                         | For other activities, people must not be empty                                       |
      | InvalidstartTimeformat | { "orderNumber": "order name", "vendorName": "vendor name", "locations": [ { "id": "LUK100081", "name": "Cube 2.15" } ], "description": "<p>test notes</p>", "startTime": "2025-11-14", "people": [ { "type": "organizer", "id": "", "name": "balasabareesh nayakanti", "email": "" } ], "title": "balasabareesh nayakanti", "type": "CATERING_ORDER", "menuItems": [ { "name": "menu1 menu2 menu3", "type": "", "quantity": 1 } ] }      | Invalid time format: 2025-11-14. Please provide a valid ISO 8601 formatted datetime. |
      | EmptyLocationsArray    | { "orderNumber": "order name", "vendorName": "vendor name", "locations": [], "description": "<p>test notes</p>", "startTime": "2025-11-14T16:35:00.000Z", "people": [ { "type": "organizer", "id": "", "name": "balasabareesh nayakanti", "email": "" } ], "title": "balasabareesh nayakanti", "type": "CATERING_ORDER", "menuItems": [ { "name": "menu1 menu2 menu3", "type": "", "quantity": 1 } ] }                                    | locations: must not be empty                                                         |
      | InvalidEmailFormat     | { "orderNumber": "order name", "vendorName": "vendor name", "locations": [ { "id": "LUK100081", "name": "Cube 2.15" } ], "description": "<p>test notes</p>", "startTime": "2025-11-17T16:35:00.000Z", "people": [ { "type": "organizer", "id": "", "name": "", "email": "asdajdkasd.com" } ], "title": "balasabareesh nayakanti", "type": "CATERING_ORDER", "menuItems": [ { "name": "menu1 menu2 menu3", "type": "", "quantity": 1 } ] } | people[].email: must be a well-formed email address                                  |
      | EmptyPeopleArray       | { "orderNumber": "order name", "vendorName": "vendor name", "locations": [ { "id": "LUK100081", "name": "Cube 2.15" } ], "description": "<p>test notes</p>", "startTime": "2025-11-14T16:35:00.000Z", "people": [], "title": "balasabareesh nayakanti", "type": "CATERING_ORDER", "menuItems": [ { "name": "menu1 menu2 menu3", "type": "", "quantity": 1 } ] }                                                                           | For other activities, people must not be empty                                       |

  #***************** Visitor Activity Scenarios ***************

  @createVisitorActivity @fetchVisitorActivity @deleteVisitorActivity
  # Endpoint: POST /create visitor activity
  # This create fetch and Delete visitor activities scenario
  Scenario: Create fetch and Delete Visitor activities

    # First: Create the Visitor Activity
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities'
    Given request with variables
      """
      {
        "type": "VISITOR",
        "title": "Visitor: Brij Rastogi",
        "preferredVisitorName": "Brij",
        "locations": [
          {
            "id": "LUK100021",
            "name": "East Wing 4.14"
          }
        ],
        "visitorType": "client",
        "visitPurpose": "Client visit",
        "visitorParkingRequired": "Yes",
        "description": "<p>I have 4 wheeler and needed a dedicated parking space</p>",
        "startTime": "2025-11-14T10:41:00.000Z",
        "endTime": "2025-11-14T17:42:00.000Z",
        "people": [
          {
            "type": "organizer",
            "name": "balasabareesh nayakanti",
            "email": "nayakanti.balasabareesh@cbre.com"
          },
          {
            "type": "visitor",
            "name": "Brij Rastogi",
            "email": "brij.rastogi@cbre.com",
            "phoneNumber": "123456789",
            "company": "CBRE"
          }
        ]
      }
      """
    When method post
    Then status 200
      And capture def visitorId = response.id

    # Second: Fetch the Visitor Activity by id
    Given url '/knowledge-graph/activities/{visitorId}' with path parameters {"visitorId": "$visitorId"}
    When method GET
    Then status 200
      And match response.id == "$visitorId"
      And match response.type == "VISITOR"
      And match response.people is array
      And match response.people[0].type == "visitor"
      And match response.people[0].name == "Brij Rastogi"
      And match response.people[0].email == "brij.rastogi@cbre.com"
      And match response.title == "Visitor: Brij Rastogi"
      And match response.people[1].type == "organizer"
      And match response.people[1].name == "balasabareesh nayakanti"
      And match response.people[1].email == "nayakanti.balasabareesh@cbre.com"
      And match response.locations is array

    # Third: Delete the Visitor activity using the stored ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities/{visitorId}' with path parameters {"visitorId": "$visitorId"}
    When method delete
    Then status 204


  @negative @Visitor-missing-mandatory-fields
  Scenario: Create Visitor activity with missing mandatory fields
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities'
    Given request with variables
      """
      <request_body>
      """
    When method post
    Then status 400
      And response contains text "<error_message>"

    Examples:
      | field                  | request_body                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           | error_message                                                                        |
      | type                   | { "title": "Visitor: balasabareesh nayakanti", "preferredVisitorName": "NRBS", "locations": [ { "id": "LUK100021", "name": "East Wing 4.14" } ], "visitorType": "client", "visitPurpose": "Client visit", "visitorParkingRequired": "Yes", "description": "<p>I have 4 wheeler and needed a dedicated parking space</p>", "startTime": "2025-11-14T10:41:00.000Z", "endTime": "2025-11-14T17:42:00.000Z", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti", "email": "nayakanti.balasabareesh@cbre.com" }, { "type": "visitor", "name": "Brij Rastogi", "email": "brij.rastogi@cbre.com", "phoneNumber": "123456789", "company": "CBRE" } ] }      | type: must not be null                                                               |
      | locations              | { "type": "VISITOR", "title": "Visitor: balasabareesh nayakanti", "preferredVisitorName": "NRBS", "visitorType": "client", "visitPurpose": "Client visit", "visitorParkingRequired": "Yes", "description": "<p>I have 4 wheeler and needed a dedicated parking space</p>", "startTime": "2025-11-14T10:41:00.000Z", "endTime": "2025-11-14T17:42:00.000Z", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti", "email": "nayakanti.balasabareesh@cbre.com" }, { "type": "visitor", "name": "Brij Rastogi", "email": "brij.rastogi@cbre.com", "phoneNumber": "123456789", "company": "CBRE" } ] }                                                     | locations: must not be empty                                                         |
      | EmptyLocationsArray    | { "type": "VISITOR", "title": "Visitor: balasabareesh nayakanti", "preferredVisitorName": "NRBS", "locations": [], "visitorType": "client", "visitPurpose": "Client visit", "visitorParkingRequired": "Yes", "description": "<p>I have 4 wheeler and needed a dedicated parking space</p>", "startTime": "2025-11-14T10:41:00.000Z", "endTime": "2025-11-14T17:42:00.000Z", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti", "email": "nayakanti.balasabareesh@cbre.com" }, { "type": "visitor", "name": "Brij Rastogi", "email": "brij.rastogi@cbre.com", "phoneNumber": "123456789", "company": "CBRE" } ] }                                    | locations: must not be empty                                                         |
      | startTime              | { "type": "VISITOR", "title": "Visitor: balasabareesh nayakanti", "preferredVisitorName": "NRBS", "locations": [ { "id": "LUK100021", "name": "East Wing 4.14" } ], "visitorType": "client", "visitPurpose": "Client visit", "visitorParkingRequired": "Yes", "description": "<p>I have 4 wheeler and needed a dedicated parking space</p>", "endTime": "2025-11-14T17:42:00.000Z", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti", "email": "nayakanti.balasabareesh@cbre.com" }, { "type": "visitor", "name": "Brij Rastogi", "email": "brij.rastogi@cbre.com", "phoneNumber": "123456789", "company": "CBRE" } ] }                            | startTime: must not be null                                                          |
      | InvalidstartTimeformat | { "type": "VISITOR", "title": "Visitor: balasabareesh nayakanti", "preferredVisitorName": "NRBS", "locations": [ { "id": "LUK100021", "name": "East Wing 4.14" } ], "visitorType": "client", "visitPurpose": "Client visit", "visitorParkingRequired": "Yes", "description": "<p>I have 4 wheeler and needed a dedicated parking space</p>", "startTime": "2025-11-14", "endTime": "2025-11-14T17:42:00.000Z", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti", "email": "nayakanti.balasabareesh@cbre.com" }, { "type": "visitor", "name": "Brij Rastogi", "email": "brij.rastogi@cbre.com", "phoneNumber": "123456789", "company": "CBRE" } ] } | Invalid time format: 2025-11-14. Please provide a valid ISO 8601 formatted datetime. |
      | InvalidEndTimeformat   | { "type": "VISITOR", "title": "Visitor: balasabareesh nayakanti", "preferredVisitorName": "NRBS", "locations": [ { "id": "LUK100021", "name": "East Wing 4.14" } ], "visitorType": "client", "visitPurpose": "Client visit", "visitorParkingRequired": "Yes", "description": "<p>I have 4 wheeler and needed a dedicated parking space</p>", "startTime": "2025-11-14T10:41:00.000Z", "endTime": "2025-11-14", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti", "email": "nayakanti.balasabareesh@cbre.com" }, { "type": "visitor", "name": "Brij Rastogi", "email": "brij.rastogi@cbre.com", "phoneNumber": "123456789", "company": "CBRE" } ] } | Invalid time format: 2025-11-14. Please provide a valid ISO 8601 formatted datetime. |
      | people                 | { "type": "VISITOR", "title": "Visitor: balasabareesh nayakanti", "preferredVisitorName": "NRBS", "locations": [ { "id": "LUK100021", "name": "East Wing 4.14" } ], "visitorType": "client", "visitPurpose": "Client visit", "visitorParkingRequired": "Yes", "description": "<p>I have 4 wheeler and needed a dedicated parking space</p>", "startTime": "2025-11-14T10:41:00.000Z", "endTime": "2025-11-14T17:42:00.000Z" }                                                                                                                                                                                                                                          | For other activities, people must not be empty                                       |
      | EmptyPeopleArray       | { "type": "VISITOR", "title": "Visitor: balasabareesh nayakanti", "preferredVisitorName": "NRBS", "locations": [ { "id": "LUK100021", "name": "East Wing 4.14" } ], "visitorType": "client", "visitPurpose": "Client visit", "visitorParkingRequired": "Yes", "description": "<p>I have 4 wheeler and needed a dedicated parking space</p>", "startTime": "2025-11-14T10:41:00.000Z", "endTime": "2025-11-14T17:42:00.000Z", "people": [] }                                                                                                                                                                                                                            | For other activities, people must not be empty                                       |


  #***************** Event Activity Scenarios ***************

  @createEventActivity @fetchEventActivity @deleteEventActivity
  # Endpoint: POST /create Event activity
  # This create fetch and Delete Event activities scenario
  Scenario: Create fetch and Delete Event activities

    # First: Create the Event Activity
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities'
    Given request with variables
      """
      {
        "type": "EVENT",
        "title": "Test Event name",
        "attendees": [
          {
            "name": "Host",
            "lastName": "HH",
            "email": "host@cbre.com"
          }
        ],
        "pointOfContactName": "balasabareesh",
        "pointOfContactLastName": "nayakanti",
        "pointOfContactEmail": "nayakanti.balasabareesh@cbre.com",
        "eventName": "Test Event name",
        "locations": [
          {
            "id": "LUK100091",
            "name": "Meeting Room 5.06"
          }
        ],
        "seatCount": 12,
        "costCenter": "1234",
        "avTechSupport": "No",
        "eventType": "Client Meeting",
        "additionalEquipment": "test",
        "description": "<p>test</p>",
        "startTime": "2025-11-18T10:10:00.000Z",
        "endTime": "2025-11-18T11:10:00.000Z",
        "people": [
          {
            "type": "organizer",
            "name": "balasabareesh nayakanti",
            "email": "nayakanti.balasabareesh@cbre.com"
          },
          {
            "type": "contact",
            "name": "balasabareesh nayakanti",
            "email": "nayakanti.balasabareesh@cbre.com"
          },
          {
            "type": "visitor",
            "name": "Host HH",
            "email": "host@cbre.com"
          }
        ]
      }
      """
    When method post
    Then status 200
      And capture def eventId = response.id

    # Second: Fetch the Event Activity by id
    Given url '/knowledge-graph/activities/{eventId}' with path parameters {"eventId": "$eventId"}
    When method GET
    Then status 200
      And match response.id == "$eventId"
      And match response.type == "EVENT"
      And match response.people is array
      And match response.locations is array

    # Third: Delete the Event activity using the stored ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities/{eventId}' with path parameters {"eventId": "$eventId"}
    When method delete
    Then status 204

  @negative @Event-missing-mandatory-fields
  Scenario: Create Event activity with missing mandatory fields
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities'
    Given request with variables
      """
      <request_body>
      """
    When method post
    Then status 400
      And response contains text "<error_message>"

    Examples:
      | field                  | request_body                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                | error_message                                                                        |
      | type                   | { "title": "Test Event name", "pointOfContactName": "balasabareesh", "pointOfContactLastName": "nayakanti", "eventName": "Test Event name", "locations": [ { "id": "LUK100091", "name": "Meeting Room 5.06" } ], "costCenter": "1234", "eventType": "Client Meeting", "description": "<p>test</p>", "startTime": "2025-11-18T17:10:00.000Z", "endTime": "2025-11-18T18:10:00.000Z", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti" }, { "type": "contact", "name": "balasabareesh nayakanti" } ] }    | type: must not be null                                                               |
      | locations              | { "type": "EVENT", "title": "Test Event name", "pointOfContactName": "balasabareesh", "pointOfContactLastName": "nayakanti", "eventName": "Test Event name", "costCenter": "1234", "eventType": "Client Meeting", "description": "<p>test</p>", "startTime": "2025-11-18T17:10:00.000Z", "endTime": "2025-11-18T18:10:00.000Z", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti" }, { "type": "contact", "name": "balasabareesh nayakanti" } ] }                                                        | locations: must not be empty                                                         |
      | EmptyLocationsArray    | { "type": "EVENT", "title": "Test Event name", "pointOfContactName": "balasabareesh", "pointOfContactLastName": "nayakanti", "eventName": "Test Event name", "locations": [ ], "costCenter": "1234", "eventType": "Client Meeting", "description": "<p>test</p>", "startTime": "2025-11-18T17:10:00.000Z", "endTime": "2025-11-18T18:10:00.000Z", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti" }, { "type": "contact", "name": "balasabareesh nayakanti" } ] }                                      | locations: must not be empty                                                         |
      | startTime              | { "type": "EVENT", "title": "Test Event name", "pointOfContactName": "balasabareesh", "pointOfContactLastName": "nayakanti", "eventName": "Test Event name", "locations": [ { "id": "LUK100091", "name": "Meeting Room 5.06" } ], "costCenter": "1234", "eventType": "Client Meeting", "description": "<p>test</p>", "endTime": "2025-11-18T18:10:00.000Z", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti" }, { "type": "contact", "name": "balasabareesh nayakanti" } ] }                            | startTime: must not be null                                                          |
      | InvalidstartTimeformat | { "type": "EVENT", "title": "Test Event name", "pointOfContactName": "balasabareesh", "pointOfContactLastName": "nayakanti", "eventName": "Test Event name", "locations": [ { "id": "LUK100091", "name": "Meeting Room 5.06" } ], "costCenter": "1234", "eventType": "Client Meeting", "description": "<p>test</p>", "startTime": "2025-11-18", "endTime": "2025-11-18T18:10:00.000Z", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti" }, { "type": "contact", "name": "balasabareesh nayakanti" } ] } | Invalid time format: 2025-11-18. Please provide a valid ISO 8601 formatted datetime. |
      | endTime                | { "type": "EVENT", "title": "Test Event name", "pointOfContactName": "balasabareesh", "pointOfContactLastName": "nayakanti", "eventName": "Test Event name", "locations": [ { "id": "LUK100091", "name": "Meeting Room 5.06" } ], "costCenter": "1234", "eventType": "Client Meeting", "description": "<p>test</p>", "startTime": "2025-11-18T18:10:00.000Z", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti" }, { "type": "contact", "name": "balasabareesh nayakanti" } ] }                          | endTime: must not be null                                                            |
      | InvalidEndTimeformat   | { "type": "EVENT", "title": "Test Event name", "pointOfContactName": "balasabareesh", "pointOfContactLastName": "nayakanti", "eventName": "Test Event name", "locations": [ { "id": "LUK100091", "name": "Meeting Room 5.06" } ], "costCenter": "1234", "eventType": "Client Meeting", "description": "<p>test</p>", "startTime": "2025-11-18T17:10:00.000Z", "endTime": "2025-11-18", "people": [ { "type": "organizer", "name": "balasabareesh nayakanti" }, { "type": "contact", "name": "balasabareesh nayakanti" } ] } | Invalid time format: 2025-11-18. Please provide a valid ISO 8601 formatted datetime. |
      | people                 | { "type": "EVENT", "title": "Test Event name", "pointOfContactName": "balasabareesh", "pointOfContactLastName": "nayakanti", "eventName": "Test Event name", "locations": [ { "id": "LUK100091", "name": "Meeting Room 5.06" } ], "costCenter": "1234", "eventType": "Client Meeting", "description": "<p>test</p>", "startTime": "2025-11-18T17:10:00.000Z", "endTime": "2025-11-18T18:10:00.000Z" }                                                                                                                       | For other activities, people must not be empty                                       |
      | EmptyPeopleArray       | { "type": "EVENT", "title": "Test Event name", "pointOfContactName": "balasabareesh", "pointOfContactLastName": "nayakanti", "eventName": "Test Event name", "locations": [ { "id": "LUK100091", "name": "Meeting Room 5.06" } ], "costCenter": "1234", "eventType": "Client Meeting", "description": "<p>test</p>", "startTime": "2025-11-18T17:10:00.000Z", "endTime": "2025-11-18T18:10:00.000Z", "people": [] }                                                                                                         | For other activities, people must not be empty                                       |

  # ***************** Activity Fetch Count Scenario ***************
  @GetActivityCount
  Scenario: Get Activity Count
    Given url '/knowledge-graph/activities/count' with query parameters {"buildingId": "<buildingId>", "from": "<from>", "to": "<to>", "interval": "<interval>"}
    When method GET
    Then status 200
      And match response.active_over_time is array
      And match response.active_over_time.length >= 0
      And match response.start_over_time is array
      And match response.start_over_time.length >= 0
      And match response.active_over_time[0].from == "#date"
      And match response.active_over_time[0].to == "#date"
      And match response.active_over_time[0].countByActivity.RESOURCE_CALENDAR == "#number"
      And match response.active_over_time[0].countByActivity.CATERING_ORDER == "#number"
      And match response.active_over_time[0].countByActivity.EVENT == "#number"
      And match response.active_over_time[0].countByActivity.TASK == "#number"
      And match response.start_over_time[0].from == "#date"
      And match response.start_over_time[0].to == "#date"
      And match response.start_over_time[0].countByActivity.RESOURCE_CALENDAR == "#number"
      And match response.start_over_time[0].countByActivity.CATERING_ORDER == "#number"
      And match response.start_over_time[0].countByActivity.EVENT == "#number"
      And match response.start_over_time[0].countByActivity.TASK == "#number"

    Examples:
      | buildingId | from                     | to                       | interval |
      | LUK100002  | 2025-11-18T00:00:00.000Z | 2025-11-18T23:59:59.999Z | 720      |
      | LUS140664  | 2025-11-18T00:00:00.000Z | 2025-11-18T23:59:59.999Z | 780      |

  @GetActivityCount @invalid-interval @negative
  Scenario: Get Activity Count with invalid interval
    Given url '/knowledge-graph/activities/count' with query parameters {"buildingId": "<buildingId>", "from": "<from>", "to": "<to>", "interval": "<invalid_interval>"}
    When method GET
    Then status 400
    Then response contains text "<error_message>"

    Examples:
      | buildingId | invalid_interval | error_message                                                         | from                     | to                       |
      | LUK100002  | -60              | interval: Interval must be a positive integer                         | 2025-11-18T00:00:00.000Z | 2025-11-18T23:59:59.999Z |
      | LUS140664  | 0                | interval: Interval must be a positive integer                         | 2025-11-18T00:00:00.000Z | 2025-11-18T23:59:59.999Z |
      | LUS140664  | abc              | interval: Interval must be a positive integer                         | 2025-11-18T00:00:00.000Z | 2025-11-18T23:59:59.999Z |
      | LUK100002  | 60               | from: Invalid datetime format. Expected: yyyy-MM-dd'T'HH:mm:ss.SSS'Z' | 2025-11-18               | 2025-11-18T23:59:59.999Z |
      | LUK100002  | 60               | to: Invalid datetime format. Expected: yyyy-MM-dd'T'HH:mm:ss.SSS'Z'   | 2025-11-18T00:00:00.000Z | 2025-11-18               |

  # **************************** CRUD operations on notes ***************************************
  @createNote @updateNote @deleteNote @notes-crud
  # Endpoint: POST/PUT/DELETE /knowledge-graph/activities/{activityId}/note
  # This scenario tests complete CRUD operations for activity notes
  Scenario: Create catering activity with only mandatory fields

    # Step 1: Create a catering activity first (to have an activityId)
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities'
    Given request with variables
      """
      {
        "type": "CATERING_ORDER",
        "locations": [
          {
            "id": "LUK100081",
            "name": "Cube 2.15"
          }
        ],
        "startTime": "<startTime>",
        "people": [
          {
            "type": "organizer",
            "name": "balasabareesh nayakanti"
          }
        ],
        "title": "Adding note activity test"
      }
      """
    When method POST
    Then status 200
      And capture def activityId = response.id

    # Step 2: CREATE - Add a note to the activity
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/knowledge-graph/activities/{activityId}/note' with path parameters {"activityId": "$activityId"}
    Given request with variables
      """
      {
        "text": "{\"type\":\"doc\",\"content\":[{\"type\":\"paragraph\",\"content\":[{\"type\":\"text\",\"text\":\"Adding a note for the first time\"}]},{\"type\":\"paragraph\",\"content\":[{\"type\":\"text\",\"text\":\"#$%^116261263123\"}]},{\"type\":\"paragraph\",\"content\":[{\"type\":\"text\",\"text\":\"Added special characters\"}]}]}"
      }
      """
    When method POST
    Then status 200

    # Step 3: READ - Fetch the activity to verify the note was added
    Given url '/knowledge-graph/activities/{activityId}/note' with path parameters {"activityId": "$activityId"}
    When method GET
    Then status 200

    # Step 4: VERIFY DELETE - Confirm note was removed
    Given url '/knowledge-graph/activities/{activityId}/note' with path parameters {"activityId": "$activityId"}
    When method DELETE
    Then status 204

    Examples:
      | startTime                |
      | 2025-11-18T19:35:00.000Z |
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
