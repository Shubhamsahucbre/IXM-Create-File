Feature: Participants service
Find Participants Availability For Specific Period.

  @participantAvail @regression1
  Scenario Outline: Validate the participants availability for Specific Period.

    Given url '/booking/participantsavailability'
    Given request
      | scheduleInterval   | <scheduleInterval>  |
      | participantEmails[0] | gunasekhar.kanumuri@cbre.com  |
      | participantEmails[1] | Brij.Rastogi@cbre.com  |
      | participantEmails[2] | Penchalaiah.Vardhineni@cbre.com  |
      | startTime | date.now()            | 
      | endTime   | date.addHours(24)      |
    When method post
    Then status 200
    Then match response.[0].participantEmail == "gunasekhar.kanumuri@cbre.com"
    And match response.[0].schedules[0].status == "#string"
    And match response.[0].schedules[0].startTime == "#notnull"
    And match response.[0].schedules[0].startTime == "#notnull"
    Then match response.[1].participantEmail == "Brij.Rastogi@cbre.com"
    And match response.[1].schedules[0].status == "#string"
    And match response.[1].schedules[0].startTime == "#notnull"
    And match response.[1].schedules[0].startTime == "#notnull"
    Then match response.[2].participantEmail == "Penchalaiah.Vardhineni@cbre.com"
    And match response.[2].schedules[0].status == "#string"
    And match response.[2].schedules[0].startTime == "#notnull"
    And match response.[2].schedules[0].startTime == "#notnull"

    Examples: 
      | scheduleInterval                   |
      | 30     |

    @participantAvail @regression1
    Scenario Outline: Validate the user availability for Specific Period.
  
      Given url '/booking/usersavailability'
      Given request
        | scheduleInterval   | <scheduleInterval>  |
        | participantEmails[0] | gunasekhar.kanumuri@cbre.com  |
        | participantEmails[1] | Brij.Rastogi@cbre.com  |
        | participantEmails[2] | Penchalaiah.Vardhineni@cbre.com  |
        | startTime | date.now()            | 
        | endTime   | date.addHours(24)      |
      When method post
      Then status 200
      Then match response.[0].startTime == "#date"
      And match response.[0].endTime == "#date"
      And match response.[0].participants[0].email == "#string"
  
      Examples: 
        | scheduleInterval                   |
        | 30     |

    @participantAvail @regression1
    Scenario: Validate the recommended people for the booking

      Given url '/booking/recommendedpeople'
      When method get
      Then status 200
      And match response.[0].firstName == "#string"
      And match response.[0].lastName == "#string"
      And match response.[0].email == "#string"
      And match response.[0].id == "#uuid"

    @participantAvail @regression1
    Scenario Outline: Validate the participants availability service with invalid request.

      Given url '/booking/participantsavailability'
      Given request
        | scheduleInterval   | <scheduleInterval>  |
        | participantEmails |   |
        | startTime | date.now()            | 
        | endTime   | date.addHours(24)      |
      When method post
      Then status 400
      Then match response.errorCode == "400 BAD_REQUEST"

      Examples: 
        | scheduleInterval                   |
        | 30     |

    @participantAvail @regression1
    Scenario Outline: Validate the user availability for Specific Period.
  
      Given url '/booking/usersavailability'
      Given request
        | scheduleInterval   | <scheduleInterval>  |
        | participantEmails[0] | gunasekhar.kanumuri@cbre.com  |
        | participantEmails[1] | Brij.Rastogi@cbre.com  |
        | participantEmails[2] | Penchalaiah.Vardhineni@cbre.com  |
        | startTime |      | 
        | endTime   |      |
      When method post
      Then status 400
      Then match response.errorCode == "BAD_REQUEST"
  
      Examples: 
        | scheduleInterval                   |
        | 30     |