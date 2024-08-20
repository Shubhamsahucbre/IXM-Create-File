Feature: Customer service
All the customer API's will be consumed through this service. All the customer API's will be consumed by portal/mobile appllications and also other services internally. The user can create, update, delete, read customer related information as per the requirement through the HOST platform.

@customer @regression
Scenario: Find All Customer
  We will be Find all customer collections

  Given url '/customer/'
  When method get
  Then status 200
  And match response == "#array"
  And match response[0].id == "#notnull"
  And match response[0].name == "#notnull"
  And match response[0].domainId == "#notnull"

@customer @regression
Scenario: Find customers by customer id
  We will be Find a customer by Id

  Given url '/customer/3310d814-0e32-46ba-90d8-140e3216ba81'
  When method get
  Then status 200
  And match response.id == "#notnull"
  And match response.name == "#notnull"
  And match response.domainId == "#notnull"

