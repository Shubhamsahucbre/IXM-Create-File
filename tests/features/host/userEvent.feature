Feature: UserEvent service
All the app User API's will be consumed through this service. These API's will be consumed by mobile/portal applications. These API's will trigger, whenever user level events will create/update/delete/find events as per requirement
@userEvent @regression
Scenario: find All User Events
  Validate the whether find All User Events

  Given url '/userevent'
  When method get
  Then status 200
  And match response == "#array"
  And match response[0].id == "#notnull"
  And match response[0].buildingId == "#uuid"
  And match response[0].buildingName == "#string"
  And match response[0].customerId == "#uuid"
  And match response[0].description == "#string"
  And match response[0].eventId == "#uuid"
  And match response[0].id == "#uuid"
  And match response[0].location == "#string"
  And match response[0].name == "#string"
  And match response[0].registrationDate == "#date"
  And match response[0].sessionEndTime == "#date"
  And match response[0].sessionStartTime == "#date"
  And match response[0].sessionTitle == "#string"
  And match response[0].userId == "#uuid"
  And match response[0].userName == "#string"

@userEvent @regression
Scenario: find a User Event by Id
  Validate the whether find a User Event by Id

  Given url '/userevent'
  When method get
  Then status 200
  Given url '/userevent'
  And path response[0].id
  When method get
  Then status 200
  And match response.id == "#notnull"
  And match response.buildingId == "#uuid"
  And match response.buildingName == "#string"
  And match response.customerId == "#uuid"
  And match response.description == "#string"
  And match response.eventId == "#uuid"
  And match response.id == "#uuid"
  And match response.location == "#string"
  And match response.name == "#string"
  And match response.registrationDate == "#date"
  And match response.sessionEndTime == "#date"
  And match response.sessionStartTime == "#date"
  And match response.sessionTitle == "#string"
  And match response.userId == "#uuid"
  And match response.userName == "#string"

@userEvent @regression
Scenario Outline: Save User Event when no invalidsessionId
  Validate the whether Save UserEvent collections with invalid sessionId

  Given url '/userevent?queryValues=eventType%20in%20(%27BTW%27)'
  When method get
  Then status 200
  Given url '/userevent'
  And path response[0].id
  When method get
  Then status 200
  Given url '/userevent'
  And request {"sessionId":"0da13d19-960d-48b2-a13d-19960d38b21c","sessionStartTime":"2034-07-24T00:00:00.000Z","customerId":"3310d814-0e32-46ba-90d8-140e3216ba81","eventId":"05656b50-9afd-4055-a56b-509afd70557b","name":"BTW","isCancel":false,"sessionEndTime":"2034-07-24T00:00:00.000Z","userId":"6599a80abddbfcf0446d5b6e5bb23167","userName":"Gunasekhar Kanumuri","sessionTitle":"Host HQ","buildingId":"83559b06-7981-4c38-ae49-9a5f68c58ee4","description":"","location":"","registrationDate":"","buildingName":"Host HQ","eventType":"<eventType>","sessionNotes":"<sessionNotes>","userEmail":"<userEmail>"}
  And I updated the new request keys "sessionId" and "customerId" with the values from the past response key "sessionId" and "customerId"
  And I updated the new request keys "eventId" and "name" with the values from the past response key "eventId" and "name"
  And I updated the new request keys "userId" and "userName" with the values from the past response key "userId" and "userName"
  And I updated the new request keys "buildingName" and "buildingId" with the values from the past response key "buildingName" and "buildingId"
  When method post
  Then status 404
  And match response.errorCode == "NOT_FOUND"
  And match response.httpStatus == "NOT_FOUND"

  Examples:
  | userEmail                   |sessionNotes                  |eventType                  |
  | ap_svc_HostApp_test@cbre.com                   | Test                   | BTW                   |

  @userEvent @regression
  Scenario: Find Session Registrations By SessionIds Get
    Validate the whether Find Session Registrations By SessionIds
  
    Given url '/userevent?queryValues=eventType%20in%20(%27BTW%27)'
    When method get
    Then status 200
    Given url '/userevent'
    And path response[0].id
    When method get
    Then status 200
    Given url '/userevent/session/'
    And path response.sessionId
    When method get
    Then status 200
    And match response.[0].registrationCount == "#string"
    And match response.[0].sessionId == "#uuid"

  @userEvent @regression
  Scenario: Find User Event By SessionId
    Validate the whether Find User Event By SessionId
  
    Given url '/userevent?queryValues=eventType%20in%20(%27BTW%27)'
    When method get
    Then status 200
    Given url '/userevent'
    And path response[0].id
    When method get
    Then status 200
    Given url '/userevent/session/user/'
    And path response.sessionId
    When method get
    Then status 200
    And match response[0].id == "#notnull"
    And match response[0].buildingId == "#uuid"
    And match response[0].buildingName == "#string"
    And match response[0].customerId == "#uuid"
    And match response[0].description == "#string"
    And match response[0].eventId == "#uuid"
    And match response[0].id == "#uuid"
    And match response[0].location == "#string"
    And match response[0].name == "#string"
    And match response[0].registrationDate == "#date"
    And match response[0].sessionEndTime == "#date"
    And match response[0].sessionStartTime == "#date"
    And match response[0].sessionTitle == "#string"
    And match response[0].userId == "#uuid"
    And match response[0].userName == "#string"