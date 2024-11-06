Feature: WorkOrder service
All the work order API's will be consumed through this service. All the work order API's will be consumed by mobile/portal applications. The user can perform read/write operations as per requirement.
@workOrder @regression
Scenario Outline: Create Work Order With Attachment
  Validate the whether we are able to Create Work Order With Attachment
  
  Given url '/building/?parentSpaceId=<parentSpaceId>&buildingNamefilter=host&status=active,none'
  When method get
  When wait for 5 seconds
  Then status 200
  And def buildingId = response.buildingList[0].buildingId
  And def buildingName = response.buildingList[0].name
  And def customerId = response.buildingList[0].customerId

  And match response.buildingList == "#array"
  
  Given url '/workorder/createwithattachment'
  Given request {"buildingId": "${buildingId}" ,"buildingName": "${buildingName}" ,"callerEmailAddress": "<callerEmailAddress>","callerProfileName":"<callerProfileName>","cmmsInstanceId":"<cmmsInstanceId>","customerId": "${customerId}" ,"customerNumber":"+1 6825568482","floor":"Floor 19","isSRByEmail":false,"locationPhone":"+1 6825568482","place":"","problemCode":141806,"problemCodeDescription":"Interior Repair - Other","problemDescription":"Test","problemName":"Door issues","srAdminEmail":"test@cbre.com","serviceProvider":"SI","serviceId":"SI7HostTST:3b1d1216f781b43eb5fba5bc45906725","source":"Host","spaceType":"General"}
  Given request.problemDescription = random("Test")
  Given request.problemName = random("Door issues")
  When method post
  When wait for 2 seconds
  Then status 201

  Examples: 
  |parentSpaceId                   | buildingName                   | callerEmailAddress                   | callerProfileName                   | cmmsInstanceId                   | customerId                   |  customerNumber                   | floor                   | isSRByEmail                   | locationPhone                   | place                   | problemCode                   | problemCodeDescription                   | problemDescription                   | problemName                   | srAdminEmail                   | serviceProvider                   | serviceId                   | source                   | spaceType                   |
  |3310d814-0e32-46ba-90d8-140e3216ba81                   | Host HQ                   | ap_svc_HostApp_test@cbre.com                   | Host Test                   | SI7HostTST                   | 3310d814-0e32-46ba-90d8-140e3216ba81                   | +1 6825568482                   | Floor 19                   | false                   | +1 6825568482                   |                    | 141806                   | Interior Repair - Other                   | Test                   | Door issues                   | test@cbre.com                   | SI                   | SI7HostTST:3b1d1216f781b43eb5fba5bc45906725                   | Host                   | General                   |


  @workOrder @regression
  Scenario Outline: Find Work Order Details
    Validate the whether we are able to Find Work Order Details
    Given url '/building/?parentSpaceId=<parentSpaceId>&buildingNamefilter=host&status=active,none'
    When method get
    When wait for 5 seconds
    Then status 200
    And def customerId = response.buildingList[0].customerId
    And def startTime = date.now()

    Given url '/workorder/?customerId=${customerId}&startTime=${startTime}'
    When method get
    When wait for 2 seconds
    Then status 200

    Examples: 
  |parentSpaceId                   |
  |3310d814-0e32-46ba-90d8-140e3216ba81                   | 