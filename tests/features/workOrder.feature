Feature: WorkOrder service
All the work order API's will be consumed through this service. All the work order API's will be consumed by mobile/portal applications. The user can perform read/write operations as per requirement.
@workOrder @regression
Scenario Outline: Create Work Order With Attachment
  Validate the whether we are able to Create Work Order With Attachment

  Given url '/workorder/createwithattachment'
  Given request
  | buildingId   | <buildingId>                  |
  | buildingName   | <buildingName>                  |
  | callerEmailAddress   | <callerEmailAddress>                  |
  | callerProfileName   | <callerProfileName>                  |
  | cmmsInstanceId   | <cmmsInstanceId>                  |
  | customerId   | <customerId>                  |
  | customerNumber   | <customerNumber>                  |
  | floor   | <floor>                  |
  | isSRByEmail   | <isSRByEmail>                  |
  | locationPhone   | <locationPhone>                  |
  | place   | <place>                  |
  | problemCode   | <problemCode>                  |
  | problemCodeDescription   | <problemCodeDescription>                  |
  | problemDescription   | <problemDescription>                  |
  | problemName   | <problemName>                  |
  | srAdminEmail   | <srAdminEmail>                  |
  | serviceProvider   | <serviceProvider>                  |
  | serviceId   | <serviceId>                  |
  | source   | <source>                  |
  | spaceType   | <spaceType>                  |
  When method post
  When wait for 2 seconds
  Then status 201

  Examples: 
  | buildingId                   | buildingName                   | callerEmailAddress                   | callerProfileName                   | cmmsInstanceId                   | customerId                   |  customerNumber                   | floor                   | isSRByEmail                   | locationPhone                   | place                   | problemCode                   | problemCodeDescription                   | problemDescription                   | problemName                   | srAdminEmail                   | serviceProvider                   | serviceId                   | source                   | spaceType                   |
  | 83559b06-7981-4c38-ae49-9a5f68c58ee4                   | Host HQ                   | ap_svc_HostApp_test@cbre.com                   | Host Test                   | SI7HostTST                   | 3310d814-0e32-46ba-90d8-140e3216ba81                   | +1 6825568482                   | Floor 19                   | false                   | +1 6825568482                   |                    | 141806                   | Interior Repair - Other                   | Test                   | Door issues                   | test@cbre.com                   | SI                   | SI7HostTST:3b1d1216f781b43eb5fba5bc45906725                   | Host                   | General                   |


  @workOrder @regression
  Scenario: Find Work Order Details
    Validate the whether we are able to Find Work Order Details

    Given url '/workorder'
    When method get
    When wait for 2 seconds
    Then status 200
