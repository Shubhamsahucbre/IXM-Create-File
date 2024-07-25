Feature: Event
All Event api's exposed from this service.These API's will be consumed by mobile/portal applications. These API's will trigger from backend, whenever the end user will create/update/delete/find any events as per requirement

@event @regression
Scenario Outline: Create Event
  Validate the whether we are able to Create Event Collections

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
  And match response.buildingId == "<buildingId>"
  And match response.id == "#uuid"
  And match response.customerId == "#uuid"
  And match response.name == "#string"
  And match response.eventType == "<eventType>"
  And match response.expirationDate == "<expirationDate>"
  And match response.description == "#string"
  And match response.displayOrder == "#number"
  And match response.imageName == "#string"
  And match response.imageUrl == "#string"
  And match response.shortDescription == "#string"
  And match response.status == "#string"
  And match response.descriptionHtml == "#string"

  Given url '/event'
  And path response.id
  And method delete
  Then status 204

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | EVENT |

@event @regression
Scenario Outline: Create a Class Event
  Validate the whether we are able to Create a classEvent Collections

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
  And match response.buildingId == "<buildingId>"
  And match response.id == "#uuid"
  And match response.customerId == "#uuid"
  And match response.name == "#string"
  And match response.eventType == "<eventType>"
  And match response.expirationDate == "<expirationDate>"
  And match response.description == "#string"
  And match response.displayOrder == "#number"
  And match response.imageName == "#string"
  And match response.imageUrl == "#string"
  And match response.shortDescription == "#string"
  And match response.status == "#string"
  And match response.descriptionHtml == "#string"

  Given url '/event'
  And path response.id
  And method delete
  Then status 204

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | CLASS |

@event @regression
Scenario Outline: Find all the events and classes of the building
  Validate the whether we are able to Find all class & event Collections

  Given url '/event/?callType=portal&buildingId=<buildingId>&queryValues=eventType%20in%20(%27CLASS%27,%27EVENT%27)'
  When method get
  When wait for 2 seconds
  Then status 200
  And match response == "#array"
  And match response.[0].auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
  And match response.[0].buildingId == "<buildingId>"
  And match response.[0].id == "#uuid"
  And match response.[0].customerId == "#uuid"
  And match response.[0].name == "#string"
  And match response.[0].description == "#string"
  And match response.[0].displayOrder == "#number"
  And match response.[0].imageName == "#string"
  And match response.[0].imageUrl == "#string"
  And match response.[0].shortDescription == "#string"

  Examples:
  | buildingId                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 |

@event @regression
Scenario Outline: Delete Event
  Validate the whether we are able to delete Event Collections

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  Given url '/event'
  And path response.id
  And method delete
  Then status 204

  Given url '/event'
  And path ${eventId}
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | EVENT |

@event @regression
Scenario Outline: Delete a Class Event
  Validate the whether we are able to delete a classEvent Collections

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  Given url '/event'
  And path response.id
  And method delete
  Then status 204

  Given url '/event'
  And path ${eventId}
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | CLASS |

@event @regression
Scenario Outline: Find an Event by Id
  Validate the whether we are able to find an Event by Id

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  Given url '/event'
  And path response.id
  And request {}
  When method get
  Then status 200
  And match response.buildingId == "<buildingId>"
  And match response.id == "#uuid"
  And match response.customerId == "#uuid"
  And match response.name == "#string"
  And match response.eventType == "<eventType>"
  And match response.expirationDate == "<expirationDate>"
  And match response.description == "#string"
  And match response.displayOrder == "#number"
  And match response.imageName == "#string"
  And match response.imageUrl == "#string"
  And match response.shortDescription == "#string"
  And match response.status == "#string"
  And match response.descriptionHtml == "#string"
  Given url '/event'
  And path response.id
  And method delete
  Then status 204

  Given url '/event'
  And path ${eventId}
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | EVENT |

@event @regression
Scenario Outline: Find an Class by Id
  Validate the whether we are able to find an Class by Id

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  Given url '/event'
  And path response.id
  And request {}
  When method get
  Then status 200
  And match response.buildingId == "<buildingId>"
  And match response.id == "#uuid"
  And match response.customerId == "#uuid"
  And match response.name == "#string"
  And match response.eventType == "<eventType>"
  And match response.expirationDate == "<expirationDate>"
  And match response.description == "#string"
  And match response.displayOrder == "#number"
  And match response.imageName == "#string"
  And match response.imageUrl == "#string"
  And match response.shortDescription == "#string"
  And match response.status == "#string"
  And match response.descriptionHtml == "#string"
  Given url '/event'
  And path response.id
  And method delete
  Then status 204

  Given url '/event'
  And path ${eventId}
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | CLASS |

@event @regression
Scenario Outline: Create a session for Class
  Validate the whether we are able to create a session for a Class

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  And def buildingId = response.buildingId
  Given url '/session'
  And request {"startDateTime": "2034-07-24T16:53:28.198Z", "endDateTime": "2034-07-24T17:23:28.198Z", "signupDueDate": "2034-07-24T16:53:28.198Z", "cancellationDeadLine": "2034-07-24T16:53:28.198Z", "title": "session Test", "duration": "30 minutes", "seatsAvailable": "10", "buildingId": "#(buildingId)", "eventId": "#(eventId)", "status": "active" }
  And I updated the new request keys "eventId" and "buildingId" with the values from the past response key "id" and "buildingId"
  When method post
  Then status 201
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
  And match response.buildingId == "<buildingId>"
  And match response.id == "#uuid"
  And match response.customerId == "#uuid"
  And match response.cancellationDeadLine == "#date"
  And match response.duration == "#string"
  And match response.endDateTime == "#date"
  And match response.eventId == "#uuid"
  And match response.seatsAvailable == "#string"
  And match response.signupDueDate == "#date"
  And match response.startDateTime == "#date"
  And match response.status == "#string"
  And match response.title == "#string"
  Given url '/event'
  And path response.eventId
  And path session
  And path response.id
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | CLASS |


@event @regression
Scenario Outline: Create a session for an Event
  Validate the whether we are able to create a session for an Event

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  And def buildingId = response.buildingId
  Given url '/session'
  And request {"startDateTime": "2034-07-24T16:53:28.198Z", "endDateTime": "2034-07-24T17:23:28.198Z", "signupDueDate": "2034-07-24T16:53:28.198Z", "cancellationDeadLine": "2034-07-24T16:53:28.198Z", "title": "session Test", "duration": "30 minutes", "seatsAvailable": "10", "buildingId": "#(buildingId)", "eventId": "#(eventId)", "status": "active" }
  And I updated the new request keys "eventId" and "buildingId" with the values from the past response key "id" and "buildingId"
  When method post
  Then status 201
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
  And match response.buildingId == "<buildingId>"
  And match response.id == "#uuid"
  And match response.customerId == "#uuid"
  And match response.cancellationDeadLine == "#date"
  And match response.duration == "#string"
  And match response.endDateTime == "#date"
  And match response.eventId == "#uuid"
  And match response.seatsAvailable == "#string"
  And match response.signupDueDate == "#date"
  And match response.startDateTime == "#date"
  And match response.status == "#string"
  And match response.title == "#string"
  Given url '/event'
  And path response.eventId
  And path session
  And path response.id
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | EVENT |

@event @regression
Scenario Outline: Find All Sessions By EventId for an Event
  Validate the whether we are able to Find All Sessions By EventId for an Event

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  And def buildingId = response.buildingId
  Given url '/session'
  And request {"startDateTime": "2034-07-24T16:53:28.198Z", "endDateTime": "2034-07-24T17:23:28.198Z", "signupDueDate": "2034-07-24T16:53:28.198Z", "cancellationDeadLine": "2034-07-24T16:53:28.198Z", "title": "session Test", "duration": "30 minutes", "seatsAvailable": "10", "buildingId": "#(buildingId)", "eventId": "#(eventId)", "status": "active" }
  And I updated the new request keys "eventId" and "buildingId" with the values from the past response key "id" and "buildingId"
  When method post
  Then status 201
  And def sessionId = response.id
  Given url '/event'
  And path eventId
  And path session
  Given request {}
  When method get
  Then status 200
  And match response == "#array"
  And match response.[0].buildingId == "<buildingId>"
  And match response.[0].id == "#uuid"
  And match response.[0].customerId == "#uuid"
  And match response.[0].cancellationDeadLine == "#date"
  And match response.[0].duration == "#string"
  And match response.[0].endDateTime == "#date"
  And match response.[0].eventId == "#uuid"
  And match response.[0].seatsAvailable == "#string"
  And match response.[0].signupDueDate == "#date"
  And match response.[0].startDateTime == "#date"
  And match response.[0].status == "#string"
  And match response.[0].title == "#string"
  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | EVENT |

@event @regression
Scenario Outline: Find a Session By Id for an Event
  Validate the whether we are able to Find a Session By Id

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  And def buildingId = response.buildingId
  Given url '/session'
  And request {"startDateTime": "2034-07-24T16:53:28.198Z", "endDateTime": "2034-07-24T17:23:28.198Z", "signupDueDate": "2034-07-24T16:53:28.198Z", "cancellationDeadLine": "2034-07-24T16:53:28.198Z", "title": "session Test", "duration": "30 minutes", "seatsAvailable": "10", "buildingId": "#(buildingId)", "eventId": "#(eventId)", "status": "active" }
  And I updated the new request keys "eventId" and "buildingId" with the values from the past response key "id" and "buildingId"
  When method post
  Then status 201
  And def sessionId = response.id
  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  Given request {}
  When method get
  Then status 200
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
  And match response.buildingId == "<buildingId>"
  And match response.id == "#uuid"
  And match response.customerId == "#uuid"
  And match response.cancellationDeadLine == "#date"
  And match response.duration == "#string"
  And match response.endDateTime == "#date"
  And match response.eventId == "#uuid"
  And match response.seatsAvailable == "#string"
  And match response.signupDueDate == "#date"
  And match response.startDateTime == "#date"
  And match response.status == "#string"
  And match response.title == "#string"
  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | EVENT |

@event @regression
Scenario Outline: Delete a Session By Id for an Event
  Validate the whether we are able to delete a Session By Id for an Event

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  And def buildingId = response.buildingId
  Given url '/session'
  And request {"startDateTime": "2034-07-24T16:53:28.198Z", "endDateTime": "2034-07-24T17:23:28.198Z", "signupDueDate": "2034-07-24T16:53:28.198Z", "cancellationDeadLine": "2034-07-24T16:53:28.198Z", "title": "session Test", "duration": "30 minutes", "seatsAvailable": "10", "buildingId": "#(buildingId)", "eventId": "#(eventId)", "status": "active" }
  And I updated the new request keys "eventId" and "buildingId" with the values from the past response key "id" and "buildingId"
  When method post
  Then status 201
  And def sessionId = response.id
  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  Given request {}
  When method get
  Then status 200
  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Given url '/event'
  And path eventId
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | EVENT |


@event @regression
Scenario Outline: Find All Sessions By EventId for an Class
  Validate the whether we are able to Find All Sessions By EventId for an Class

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  And def buildingId = response.buildingId
  Given url '/session'
  And request {"startDateTime": "2034-07-24T16:53:28.198Z", "endDateTime": "2034-07-24T17:23:28.198Z", "signupDueDate": "2034-07-24T16:53:28.198Z", "cancellationDeadLine": "2034-07-24T16:53:28.198Z", "title": "session Test", "duration": "30 minutes", "seatsAvailable": "10", "buildingId": "#(buildingId)", "eventId": "#(eventId)", "status": "active" }
  And I updated the new request keys "eventId" and "buildingId" with the values from the past response key "id" and "buildingId"
  When method post
  Then status 201
  And def sessionId = response.id
  Given url '/event'
  And path eventId
  And path session
  Given request {}
  When method get
  Then status 200
  And match response == "#array"
  And match response.[0].buildingId == "<buildingId>"
  And match response.[0].id == "#uuid"
  And match response.[0].customerId == "#uuid"
  And match response.[0].cancellationDeadLine == "#date"
  And match response.[0].duration == "#string"
  And match response.[0].endDateTime == "#date"
  And match response.[0].eventId == "#uuid"
  And match response.[0].seatsAvailable == "#string"
  And match response.[0].signupDueDate == "#date"
  And match response.[0].startDateTime == "#date"
  And match response.[0].status == "#string"
  And match response.[0].title == "#string"
  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | CLASS |

@event @regression
Scenario Outline: Find a Session By Id for a Class
  Validate the whether we are able to Find a Session By Id for a Class

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  And def buildingId = response.buildingId
  Given url '/session'
  And request {"startDateTime": "2034-07-24T16:53:28.198Z", "endDateTime": "2034-07-24T17:23:28.198Z", "signupDueDate": "2034-07-24T16:53:28.198Z", "cancellationDeadLine": "2034-07-24T16:53:28.198Z", "title": "session Test", "duration": "30 minutes", "seatsAvailable": "10", "buildingId": "#(buildingId)", "eventId": "#(eventId)", "status": "active" }
  And I updated the new request keys "eventId" and "buildingId" with the values from the past response key "id" and "buildingId"
  When method post
  Then status 201
  And def sessionId = response.id
  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  Given request {}
  When method get
  Then status 200
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
  And match response.buildingId == "<buildingId>"
  And match response.id == "#uuid"
  And match response.customerId == "#uuid"
  And match response.cancellationDeadLine == "#date"
  And match response.duration == "#string"
  And match response.endDateTime == "#date"
  And match response.eventId == "#uuid"
  And match response.seatsAvailable == "#string"
  And match response.signupDueDate == "#date"
  And match response.startDateTime == "#date"
  And match response.status == "#string"
  And match response.title == "#string"
  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | CLASS |

@event @regression
Scenario Outline: Delete a Session By Id for a Class
  Validate the whether we are able to delete a Session By Id for a Class

  Given url '/event'
  Given form field event = {"description":"Test Event","name":"API Test Event","expirationDate":"<expirationDate>","eventType":"<eventType>","descriptionHtml":"<p>Test Event</p>","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/eventscontainer/0482ccbab5772b6382bf722357894e8b.jpeg","displayOrder":47,"shortDescription":"Test Event","imageName":"Screenshot 2024-07-18 at 1.02.52 PM.png","buildingId":"<buildingId>"}
  When method post
  When wait for 2 seconds
  Then status 201
  And def eventId = response.id
  And def buildingId = response.buildingId
  Given url '/session'
  And request {"startDateTime": "2034-07-24T16:53:28.198Z", "endDateTime": "2034-07-24T17:23:28.198Z", "signupDueDate": "2034-07-24T16:53:28.198Z", "cancellationDeadLine": "2034-07-24T16:53:28.198Z", "title": "session Test", "duration": "30 minutes", "seatsAvailable": "10", "buildingId": "#(buildingId)", "eventId": "#(eventId)", "status": "active" }
  And I updated the new request keys "eventId" and "buildingId" with the values from the past response key "id" and "buildingId"
  When method post
  Then status 201
  And def sessionId = response.id
  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  Given request {}
  When method get
  Then status 200
  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  And method delete
  Then status 204

  Given url '/event'
  And path eventId
  And path session
  And path sessionId
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Given url '/event'
  And path eventId
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | buildingId                   |  expirationDate                   |  eventType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2035-07-31T17:55:00.000Z | CLASS |

@event @regression
Scenario Outline: Find an event using invalid EventId
  Validate the whether we are able to find an event with invalid EventId

  Given url '/event'
  And path <eventId>
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | eventId                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 |

@event @regression
Scenario Outline: Find an event using invalid EventId and invalid sessionId
  Validate the whether we are able to find an event with invalid EventId and invalid sessionId

  Given url '/event'
  And path <eventId>
  And path session
  And path <sessionId>
  Given request {}
  When method get
  Then status 200
  And match response == {}

  Examples:
  | eventId                   | sessionId                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 83559b06-7981-4c38-ae49-9a5f68c58ee4 |