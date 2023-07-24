Feature: Booking service

  @azure
  Scenario: Delete user bookings from now to next 2 hours
    Given url '/booking/userschedule/?spacesVersion=2.0&startTime=#(date.addMinutes(-15))#&endTime=#(date.addHours(2))#'
    When method get
    Then status 200
    Given url '/booking'
    When method delete
    Then status 200

  @azure
  Scenario: User creates a booking from now to next 1 hour and then deletes it
    We will be checking that we can create the booking, 
    compare values in Graph and delete booking

    Given url '/booking'
    Given request
      | subject   | test                  |
      | body      |                       |
      | location  |                       | 
      | startTime | date.now()            | 
      | endTime   | date.addHours(1)      |
    When method post
    Then status 200
    Then match response.subject == "test"
    And match response.id == "#notnull"
    And match response ==
      | startTime               | request.startTime     | 
      | endTime                 | request.endTime       | 
      | organizer.email.address | Host.Test@cbre.com    |
      | organizer.email.name    | #notnull              |
    Given url 'https://graph.microsoft.com/v1.0/me/events/'
    Given path response.id
    When method get
    Then status 200
    Given url '/booking'
    When method delete
    Then status 200

  @test
  Scenario: use reusable Feature
    Given call feature cleanup.feature