Feature: Visitor service
All the visitor invitation API's will be exposed through this service. It will be consumed by mobile application. The client of envoy/proxy click adapter will uses these API's to perform read/write operations of visitor invitation with the help of HOST paltform
@visitorInvitation @regression2
Scenario: Visitor service
  Validate the whether we are able to Create Visitor Invitation

  Given url '/visitor/invitation'
  Given request
    | visitors.[0].mobile   | +16825568482 |
    | visitors.[0].phone   | +16825568482 |
    | visitors.[0].firstName   | TestUser |
    | visitors.[0].companyName   | CBRE |
    | visitors.[0].mobilePrefix   | +1 |
    | visitors.[0].email   | "cbretest@cbre.com" |
    | visitors.[0].language   | en |
    | visitors.[0].lastName   | visitor |
    | visitors.[0].id   | "" |
    | id  | "" |
    | booking.title  | Visit Test |
    | booking.description  | "Visit Test" |
    | booking.bookingId  | "" |
    | booking.startAt  | date.addHours(1)      |
    | booking.endAt  | date.addHours(2)      |
    | booking.hostId  | "" |
    | booking.buildingAddress  | Floor 19  2100 Ross Avenue |
    | booking.buildingId  | 83559b06-7981-4c38-ae49-9a5f68c58ee4 |
    | booking.location  | 2100ROSS-19TH-KNOX |
    | booking.buildingTimezone  | "America\/Chicago" |
    | booking.visitorXMapId  | CO-DRGH317 |
    | booking.buildingName  | Knox |
  Given request.visitors[0].firstName = random("TestUser")
  Given request.visitors[0].lastName = random("visitor")
  Given request.visitors[0].email = random("cbretest") + "@cbre.com"
  Given request.booking.title = random("Visit Test")
  Given request.booking.description = random("Visit Test")
  When method post
  Then status 201
  And match response.visitors[0].firstName == "#string"
  And match response.visitors[0].lastName == "#string"
  And match response.visitors[0].email == "#string"
  And match response.booking.title == "#string"
  And match response.booking.description == "#string"