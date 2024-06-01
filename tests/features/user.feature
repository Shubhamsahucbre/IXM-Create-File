Feature: All the app registration API's will be consumed through this service. These API's will be consumed by mobile/portal applications
User service feature

@user @regression
Scenario: lookup user from authorization tokens
  App initializes by looking up current user based on his auth token

  Given url '/user/init'
  When method get
  Then status 200
  And match response == { "id": "#notnull" }
  And match response.id == "#string"
  And match response ==
    | auditInfo.createDate  | #null     |
  
@user @regression
Scenario Outline: Fetch users based on the email
  Validate whether the user is able to fetch the user based on the email

  Given url '/user/?email=<useremail>'
  When method get
  Then status 200
  And match response == { "id": "#notnull" }
  And match response.customerId == "#notnull"

Examples: 
| useremail                   | 
| ap_svc_HostApp_test@cbre.com    |

@user @regression
Scenario Outline: Fetch User by userId
  Validate whether we are able to Fetch User by userId

  Given url '/user/?email=<useremail>'
  When method get
  Then status 200
  And match response.customerId == "#notnull"
  #fetch user by id
  Given url '/user'
  And path response.id
  When method get
  Then status 200
  And match response == { "id": "#notnull" }
  And match response.customerId == "#notnull"

Examples: 
| useremail                   |
| ap_svc_HostApp_test@cbre.com    |

@user @regression
Scenario: fetch isGlobalAdminUser and customers by tokens
  Validate whether we are able to fetch isGlobalAdminUser and customers by tokens

  Given url '/user/search/tokens'
  When method get
  Then status 200
  And match response.userEmail == "#notnull"
  And match response.globalAdmin == "#boolean"
  And match response.customerIds == "#array"

@user @regression
Scenario Outline: Create a User
  Validate whether we are able to create a user

  Given url '/user/?email=<useremail>'
  When method get
  Then status 200
  And match response.customerId == "#notnull"
  And def response1 = response
  And def userid = eval(response1.id)
  And def customerId = eval(response1.customerId)
  And def resourceXRefId = eval(response1.resourceXRefId)
  And def preferredBuildingId = eval(response1.preferredBuildingId)
  And def preferredFloorId = eval(response1.preferredFloorId)
  Given url '/user'
  And request {"email":"<email>","firstName":"<firstName>","lastName":"<lastName>","onBoarded":false,"customerId":"<customerId>","ticketNumber":"NDY-TEST","roles":[]}
  When method post
  Then status 201
  And match response == { "id": "#notnull" }
  And match response.customerId == "#notnull"
  And match response.email == "<email>"
  And match response.firstName == "<firstName>"
  And match response.lastName == "<lastName>"
  And def userId = response.id
  Given url '/user'
  Given path response.id
  When method delete
  Then status 200

  Given url '/user'
  And path ${userId}
  When method get
  Then status 404

Examples: 
| useremail                   | email                   | firstName                   | lastName                   | customerId                   | 
| ap_svc_HostApp_test@cbre.com    | host.test3@cbre.com    | User3-API                   | Test3                   | 3310d814-0e32-46ba-90d8-140e3216ba81                   | 

@user @regression
Scenario Outline: Fetch users by customer
  Validate whether we are able to Fetch users by customer

  Given url '/user/?email=<useremail>'
  When method get
  Then status 200
  And match response.customerId == "#notnull"
  And match response.roles == "#array"
  And def customerId = response.customerId
  #fetch user by id
  Given url '/user/customer/'
  And path response.customerId
  When method get
  Then status 200
  And match response == "#array"
  And match response[1].customerId == "#notnull"
  And match response[1].id == "#notnull"
  And match response[1].email == "#notnull"

Examples: 
| useremail                   |
| ap_svc_HostApp_test@cbre.com    |

@user @regression
Scenario Outline: Fetch users by preferred buildingId
  Validate whether we are able to Fetch users by preferred buildingId

  Given url '/user/preferredBuilding/<preferredBuildingId>'
  When method get
  Then status 200
  And match response == "#array"
  And match response[1].customerId == "#notnull"
  And match response[1].id == "#notnull"
  And match response[1].email == "#notnull"

Examples: 
| preferredBuildingId                   |
| 83559b06-7981-4c38-ae49-9a5f68c58ee4   |

@users
Scenario Outline: Update a User
  Validate whether we are able to update a user

  Given url '/user/?email=<email>'
  When method get
  Then status 200
  And match response.customerId == "#notnull"
  And def userid = response.id
  Given url '/user/update'
  And request {"id":"#(userid)#","auditInfo":{"createdBy":"<email>","createDate":"1604510859863","lastModifiedBy":"host.test3@cbre.com","lastModifiedDate":"1701462123515"},"email":"<email>","firstName":"<firstName>","lastName":"<lastName>","customerId":"<customerId>","onBoarded":false,"isPreferredFloorPickerShown":false,"isCalendarAccessBlocked":false,"isCalendarEnabledByUser":true,"isCalendarAccessBlockedChanged":false,"ticketNumber":"NDY","roles":[],"isGlobalAdmin":false,"loginHistory":[],"optInOutCollaboration":"NOT_SET"}
  #When update the request with key "id" with value from variable "#(userid)#"
  Then status 200
  When method post
  Then status 201
  And match response == { "id": "#notnull" }
  And match response.customerId == "#notnull"
  And match response.email == "<email>"
  And match response.firstName == "<firstName>"
  And match response.lastName == "<lastName>"
  And def userId = response.id

  Given url '/user'
  And path #(userId)#
  When method get
  Then status 404

Examples: 
| email                   | firstName                   | lastName                   | customerId                   | 
| ap_svc_HostApp_test@cbre.com    | Host                   | User                   | 3310d814-0e32-46ba-90d8-140e3216ba81                   | 

@user @regression
Scenario Outline: Delete a User
  Validate whether we are able to delete a user

  Given url '/user/?email=<useremail>'
  When method get
  Then status 200
  And match response.customerId == "#notnull"
  And def userId = response.id

  Given url '/user'
  And request {"email":"<email>","firstName":"<firstName>","lastName":"<lastName>","onBoarded":false,"customerId":"<customerId>","ticketNumber":"NDY-TEST","roles":[]}
  When method post
  Then status 201
  And match response == { "id": "#notnull" }
  And match response.customerId == "#notnull"
  And match response.email == "<email>"
  And match response.firstName == "<firstName>"
  And match response.lastName == "<lastName>"
  And def newUserId = response.id
  Given url '/user'
  Given path response.id
  When method delete
  Then status 200

  Given url '/user'
  And path ${newUserId}
  When method get
  Then status 404

Examples: 
| useremail                   | email                   | firstName                   | lastName                   | customerId                   | 
| ap_svc_HostApp_test@cbre.com    | host.test3@cbre.com    | User3-API                   | Test3                   | 3310d814-0e32-46ba-90d8-140e3216ba81                   | 

@user @regression
Scenario Outline: Fetch users by invalid preferred buildingId
  Validate whether we are able to Fetch users by invalid preferred buildingId

  Given url '/user/preferredBuilding/<preferredBuildingId>'
  When method get
  Then status 200
  And match response == {}
Examples: 
| preferredBuildingId                   |
| 83559b06-7981-4c38-ae49-92a5f68c58ee4   |

@user @regression
Scenario Outline: Fetch users by invalid email address
  Validate whether we are able to Fetch users by invalid email address

  Given url '/user/?email=<invalidEmail>'
  When method get
  Then status 404
  And match response.errorCode == "NOT_FOUND"
  And match response.message == "User not found for email : <invalidEmail>"
  And match response.httpStatus == "NOT_FOUND"
Examples: 
| invalidEmail                   |
| host.test3@cbre.ecom   |

@user @regression
Scenario Outline: Delete a invalid user
  Validate whether we are able to delete a user by invalid id

  Given url '/user/<invaliduserId>'
  When method delete
  Then status 404

Examples: 
| invaliduserId                   |
| 254e19bb-aea9-4b20-964b-95b250d08ae24                   |

