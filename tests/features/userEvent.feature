Feature: UserEvent service
All the app User API's will be consumed through this service. These API's will be consumed by mobile/portal applications. These API's will trigger, whenever user level events will create/update/delete/find events as per requirement
@userEvent @regression2
Scenario: Find User Event Record By UserEventId
  Validate the whether Find User Event Record By UserEventId

  Given url '/userevent'
  When method get
  Then status 200
  And match response == "#notnull"
  

  Examples: 
      | userEventId                   | 
      | 065d5f7f-4482-4c7b-85e4-f4aedefde2dd     |