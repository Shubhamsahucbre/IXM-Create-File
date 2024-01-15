Feature: Booking service

  @azure @regression
  Scenario: Delete user bookings from now to next 2 hours
    Given url '/booking/userschedule/?spacesVersion=2.0&startTime=#(date.addMinutes(-15))#&endTime=#(date.addHours(2))#'
    When method get
    Then status 200
    Given url '/booking'
    When method delete
    Then status 200

  @azure @regression
  Scenario: User creates a booking from now to next 1 hour without a space and then deletes it
    We will be checking that we can create the booking, 
    compare values in Graph and delete booking

    Given url '/booking'
    Given request
      | subject   | API Test - Create Booking                  |
      | body      |                       |
      | location  |                       | 
      | startTime | date.now()            | 
      | endTime   | date.addHours(1)      |
    When method post
    Then status 200
    Then match response.subject == "API Test - Create Booking"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | ap_svc_HostApp_test@cbre.com    |
      | organizer.email.name    | #notnull              |
    Given url 'https://graph.microsoft.com/v1.0/me/events/'
    Given path response.id
    When method get
    Then status 200
    Given url '/booking'
    When method delete
    Then status 200

  @azure @regression
  Scenario: User create a booking with valid attendees, times and a booking space
    We will be checking that we can create the booking, 
    compare values in Graph.

    Given url '/booking'
    Given request
      | subject   | API test - Create a booking with valid Times, Attendees and space |
      | body      |    API testing - Karate |
      | participants[0].email | "gunasekhar.kanumuri@cbre.com"  |
      | participants[1].email | "mahender.baddam@cbre.com"  |
      | location  | SSCOE19thFloorITConfRoom-Lakewood@cbre.com  | 
      | startTime | date.now()            | 
      | endTime   | date.addHours(1)      |
    When method post
    Then status 200
    Then match response.subject == "API test - Create a booking with valid Times, Attendees and space"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | ap_svc_HostApp_test@cbre.com    |
      | organizer.email.name    | #notnull              |
    Given url 'https://graph.microsoft.com/v1.0/me/events/'
    Given path response.id
    When method get
    Then status 200

    When method delete
    Then status 200
    Given url '/booking'
    When method delete
    Then status 200

  @azure @regression
  Scenario: User updates a booking times for a booking which was already created
    We will be checking that we can create the booking, 
    compare values in Graph and update the booking and update the times.

    Given url '/booking'
    Given request
      | subject   | Create Booking - update times  |
      | body      |    API testing - Karate |
      | participants[0].email | gunasekhar.kanumuri@cbre.com  |
      | location  | SSCOE19thFloorITConfRoom-Lakewood@cbre.com  | 
      | startTime | date.now()            | 
      | endTime   | date.addHours(1)      |
    When method post
    Then status 200
    Then match response.subject == "Create Booking - update times"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | ap_svc_HostApp_test@cbre.com    |
      | organizer.email.name    | #notnull              |
    Given url 'https://graph.microsoft.com/v1.0/me/events/'
    Given path response.id
    When method get
    Then status 200
   
    Given url '/booking'
    And path response.id
     Given request
      | subject   | API testing - Karate-Update booking times  |
      | body      | API testing - Karate-Update booking times |
      | participants[0].email | gunasekhar.kanumuri@cbre.com  |
      | location  | SSCOE19thFloorITConfRoom-Lakewood@cbre.com  | 
      | startTime | date.addHours(2)      | 
      | endTime   | date.addHours(3)      |
    When method put
    Then status 200
    Then match response.subject == "API testing - Karate-Update booking times"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | ap_svc_HostApp_test@cbre.com    |
      | organizer.email.name    | #notnull              |

    When method delete
    Then status 200
    Given url '/booking'
    When method delete
    Then status 200

  @azure @regression
  Scenario: User updated a booking space for a booking which was already created
    We will be checking that we can create the booking, 
    compare values in Graph and update the booking and update the space.

    Given url '/booking'
    Given request
      | subject   | API test - Update the Conference Room |
      | body      |    API testing - Karate |
      | participants[0].email | gunasekhar.kanumuri@cbre.com  |
      | location  | SSCOE19thFloorITConfRoom-Lakewood@cbre.com  | 
      | startTime | date.now()            | 
      | endTime   | date.addHours(1)      |
    When method post
    Then status 200
    Then match response.subject == "API test - Update the Conference Room"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | ap_svc_HostApp_test@cbre.com    |
      | organizer.email.name    | #notnull              |
    Given url 'https://graph.microsoft.com/v1.0/me/events/'
    Given path response.id
    When method get
    Then status 200
   
    Given url '/booking'
    And path response.id
    Given request
      | subject   | API test - updated the Conference Room |
      | body      |    API testing - Karate |
      | participants[0].email | "gunasekhar.kanumuri@cbre.com"  |
      | participants[1].email | "mahender.baddam@cbre.com"  |
      | location  | SSCOE19thFloorITConfRoom-Knox@cbre.com  | 
      | startTime | date.now()            | 
      | endTime   | date.addHours(1)      |
    And def prepresp = karate.prevRequest          
    When method put
    Then status 200
    Then match response.subject == "API test - updated the Conference Room"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | ap_svc_HostApp_test@cbre.com    |
      | organizer.email.name    | #notnull              |

    When method delete
    Then status 200
    Given url '/booking'
    When method delete
    Then status 200

  @azure @regression
  Scenario: User updates the attendees for a booking which was already created
    We will be checking that we can create the booking, 
    compare values in Graph and update the booking and update the attendees.

    Given url '/booking'
    Given request
      | subject   | API test -  update Attendees  |
      | body      |    API testing - Karate |
      | participants[0].email | gunasekhar.kanumuri@cbre.com  |
      | location  | SSCOE19thFloorITConfRoom-Lakewood@cbre.com  | 
      | startTime | date.now()            | 
      | endTime   | date.addHours(1)      |
    When method post
    Then status 200
    Then match response.subject == "API test -  update Attendees"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | ap_svc_HostApp_test@cbre.com    |
      | organizer.email.name    | #notnull              |
    Given url 'https://graph.microsoft.com/v1.0/me/events/'
    Given path response.id
    When method get
    Then status 200
   
    Given url '/booking'
    And path response.id
     Given request
     | subject   | API test - Updated attendees  |
     | body      |    API testing - Karate |
     | participants[0].email | gunasekhar.kanumuri@cbre.com  |
     | participants[1].email | mahender.baddam@cbre.com  |
     | participants[2].email | shalabh.dixit@cbre.com  |
     | participants[3].email | brij.rastogi@cbre.com  |
     | location  | SSCOE19thFloorITConfRoom-Lakewood@cbre.com  | 
     | startTime | date.now()            | 
     | endTime   | date.addHours(1)      |

    When method put
    Then status 200
    Then match response.subject == "API test - Updated attendees"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | ap_svc_HostApp_test@cbre.com    |
      | organizer.email.name    | #notnull              |

    When method delete
    Then status 200
    Given url '/booking'
    When method delete
    Then status 200

  @azure @regression
  Scenario: User updates the attendees, times and a booking space for a booking which was already created
    We will be checking that we can create the booking, 
    compare values in Graph and update the booking and update the attendees, times and the space.

    Given url '/booking'
    Given request
      | subject   | API test -  update the Times, Attendees and space  |
      | body      |    API testing - Karate |
      | participants[0].email | gunasekhar.kanumuri@cbre.com  |
      | location  | SSCOE19thFloorITConfRoom-Lakewood@cbre.com  | 
      | startTime | date.now()            | 
      | endTime   | date.addHours(1)      |
    When method post
    Then status 200
    Then match response.subject == "API test -  update the Times, Attendees and space"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | ap_svc_HostApp_test@cbre.com    |
      | organizer.email.name    | #notnull              |
    Given url 'https://graph.microsoft.com/v1.0/me/events/'
    Given path response.id
    When method get
    Then status 200
   
    Given url '/booking'
    And path response.id
     Given request
      | subject   | API test - Updated booking Times, Attendees and space  |
      | body      | API testing - Karate |
      | participants[0].email | gunasekhar.kanumuri@cbre.com  |
      | participants[1].email | mahender.baddam@cbre.com  |
      | participants[2].email | shalabh.dixit@cbre.com  |
      | participants[3].email | brij.rastogi@cbre.com  |
      | location  | SSCOE19thFloorITConfRoom-Knox@cbre.com  |
      | startTime | date.addHours(2)      | 
      | endTime   | date.addHours(3)      |
    When method put
    Then status 200
    Then match response.subject == "API test - Updated booking Times, Attendees and space"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | ap_svc_HostApp_test@cbre.com    |
      | organizer.email.name    | #notnull              |

    When method delete
    Then status 200
    Given url '/booking'
    When method delete
    Then status 200

@azure @regression
Scenario: Validate the Endbooking for a current happening booking
    We will be checking that we can create the booking, 
    compare values in Graph and update the booking

    Given url '/booking'
    Given request
      | subject   | API test - End Booking |
      | body      |    API testing - Karate |
      | participants[0].email | gunasekhar.kanumuri@cbre.com  |
      | location  | SSCOE19thFloorITConfRoom-Lakewood@cbre.com  | 
      | startTime | date.now()            | 
      | endTime   | date.addHours(1)      |
    When method post
    Then status 200
    Then match response.subject == "API test - End Booking"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | ap_svc_HostApp_test@cbre.com    |
      | organizer.email.name    | #notnull              |
    Given url 'https://graph.microsoft.com/v1.0/me/events/'
    Given path response.id
    When method get
    Then status 200

    When method delete
    Then status 200
    Given url '/booking'
    When method delete
    Then status 200

  @azure @regression
  Scenario: use reusable Feature
    Given call feature cleanup.feature