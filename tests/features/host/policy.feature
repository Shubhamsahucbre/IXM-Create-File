Feature: Policy service
All the policy API's will be consumed through this service. App menus will be configured through portal application by using these API's. It is configured at customer and building level. Once it is configured through portal , the end user can see experience different policies through HOST app
@policy @regression
Scenario: Find All Policy Collections
  Validate the whether we are able to get all the policy collections

  Given url '/config/policy/'
  When method get
  Then status 200
  And match response == "#notnull"
  And match response == "#array"
  And match response[0].id == "#uuid"
  And match response[0].code == "#notnull"
  And match response[0].name == "#notnull"
  And match response[0].url == "#notnull"


@policy @regression
Scenario Outline: Create Policy
  Validate the whether we are able to create a policy collections

  Given url '/config/policy/'
  When method get
  Then status 200
  And def policy = response[0].id
  And def code = response[0].code
  And def name = response[0].name
  And def url = response[0].url

  Given url '/config/policy/'
  And request {"name": "<name>", "code": "<code>", "url": "<url>"}
  When method post
  Then status 201
  And match response == "#notnull"
  And match response.id == "#uuid"
  And match response.code == "#notnull"
  And match response.name == "#notnull"
  And match response.url == "#notnull"

  Given url '/config/policy/'
  And path response.id
  When method delete
  Then status 200

  Examples: 
  | name                   | code                   | url                   |
  | Test Policy                   | policy.TEST                   | https://host.cbre.com/hwaprivacypolicy                   |


@policy @regression
Scenario Outline: Find a Policy by ID
  Validate the whether we are able to find a policy by ID

  Given url '/config/policy/'
  And request {"name": "<name>", "code": "<code>", "url": "<url>"}
  When method post
  Then status 201

  Given url '/config/policy/'
  And path response.id
  When method get
  Then status 200
  And match response == "#notnull"
  And match response.id == "#uuid"
  And match response.code == "#notnull"
  And match response.name == "#notnull"
  And match response.url == "#notnull"  

  Given url '/config/policy/'
  And path response.id
  When method delete
  Then status 200

  Examples: 
  | name                   | code                   | url                   |
  | Test Dummy Policy                   | policy.TESTDUMMY                   | https://host.cbre.com/hwaprivacypolicy                   |

@policy @regression
Scenario Outline: Delete a Policy by ID
  Validate the whether we are able to delete a policy by ID

  Given url '/config/policy/'
  And request {"name": "<name>", "code": "<code>", "url": "<url>"}
  When method post
  Then status 201  

  Given url '/config/policy/'
  And path response.id
  When method delete
  Then status 200

  Examples: 
  | name                   | code                   | url                   |
  | Test Dummy Policy                   | policy.TESTDUMMY                   | https://host.cbre.com/hwaprivacypolicy                   |