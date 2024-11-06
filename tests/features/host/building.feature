Feature: Building service
Buidling service feature

@building @regression
Scenario: Validate the domain configs
  Validate the domain config, client ID and provider name for the client

  Given url '/domainconfig/domain/?domainname=cbre.com'
  When method get
  When wait for 2 seconds
  Then status 200
  And match response == { "domainId": "#notnull" }
  And match response.domainId == "#uuid"
  And match response ==
    | clientId             |     abce679a-06c1-4ec7-8f11-3f396d860fc2    |
    | providerName              | Azure AD    |

@building @regression
Scenario: Validate the building country info
  Validate the country info for the building

  Given url '/building/country'
  When method get
  When wait for 2 seconds
  Then status 200
  And match response[0].id == "#uuid"
  And match response[0] ==
  | currencyCode             |     #notnull    |
  | currencyName              | #notnull    |
  | id             |     #uuid    |
  | isoCode              | #notnull    |

@building @regression
Scenario: Create Building
  Validate the whether we are able to Add building details to the database through the portal

  Given url '/building'
  Given request {"address":{"address":"2100 Ross ave","city":"Dallas","postcode":"75063","countryId":"62e63c67-1079-433d-a63c-671079833d91","stateId":"65481cc0-e448-4845-881c-c0e448e8456f","timezoneId":"86516db7-43db-4b28-916d-b743dbeb2876","countryCode":"US","country":"US","stateCode":"TX","state":"Texas","timezone":"America/Chicago","currencyCode":"USD","currencyName":"US Dollar"},"buildingEntry":{"facilityStatus":"open"},"buildingInfo":{"overview":"Test building1","buildingContactNumber":"+1 1800180010"},"customerId":"3310d814-0e32-46ba-90d8-140e3216ba81","geographyIds":{"countrySpaceId":"a0f93e81-639f-4dd2-b93e-81639f0dd2b6","regionSpaceId":"87357b08-22af-400e-b57b-0822af600e95","stateSpaceId":"6249f669-fac8-4511-89f6-69fac845110a"},"location":{"gpsCoordinates":{"latitude":"12.93493","longitude":"24.95939"}},"name":"#(buildingName)","parentSpaceId":"87357b08-22af-400e-b57b-0822af600e95","space":{"mapSpaceXRefId":"TEST-BUILDING2"},"status":"Active","type":"Venue","buildingSize":"2000","mapSpaceXRefId":"TEST-BUILDING2"}
  Given request.name = random("Host HQ")
  Given request.space.mapSpaceXRefId = random("HOSTHQ")
  When method post
  When wait for 2 seconds
  Then status 201
  And match response.buildingId == "#notnull"
  And match response.geographyIds == { "regionSpaceId": "#notnull","countrySpaceId": "#notnull", "stateSpaceId": "#notnull"}
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}
  Given url '/building/'
  And path response.id
  When method delete
  Then status 204
  
@building @regression
Scenario: Find a Building by its ID
  Validate the whether we are able to find a building by ID

  Given url '/building'
  Given request {"address":{"address":"2100 Ross ave","city":"Dallas","postcode":"75063","countryId":"62e63c67-1079-433d-a63c-671079833d91","stateId":"65481cc0-e448-4845-881c-c0e448e8456f","timezoneId":"86516db7-43db-4b28-916d-b743dbeb2876","countryCode":"US","country":"US","stateCode":"TX","state":"Texas","timezone":"America/Chicago","currencyCode":"USD","currencyName":"US Dollar"},"buildingEntry":{"facilityStatus":"open"},"buildingInfo":{"overview":"Test building1","buildingContactNumber":"+1 1800180010"},"customerId":"3310d814-0e32-46ba-90d8-140e3216ba81","geographyIds":{"countrySpaceId":"a0f93e81-639f-4dd2-b93e-81639f0dd2b6","regionSpaceId":"87357b08-22af-400e-b57b-0822af600e95","stateSpaceId":"6249f669-fac8-4511-89f6-69fac845110a"},"location":{"gpsCoordinates":{"latitude":"12.93493","longitude":"24.95939"}},"name":"#(buildingName)","parentSpaceId":"87357b08-22af-400e-b57b-0822af600e95","space":{"mapSpaceXRefId":"TEST-BUILDING2"},"status":"Active","type":"Venue","buildingSize":"2000","mapSpaceXRefId":"TEST-BUILDING2"}
  Given request.name = random("Host HQ")
  Given request.space.mapSpaceXRefId = random("HOSTHQ")
  When method post
  When wait for 2 seconds
  And def buildingId1 = response.buildingId
  Then status 201
  And match response.buildingId == "#notnull"
  And match response.geographyIds == { "regionSpaceId": "#notnull","countrySpaceId": "#notnull", "stateSpaceId": "#notnull"}
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}

  Given url '/building/'
  And path buildingId1
  When method get
  When wait for 2 seconds
  Then status 200
  And match response.geographyIds == { "regionSpaceId": "#notnull","countrySpaceId": "#notnull", "stateSpaceId": "#notnull"}
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}
 
  Given url '/building/'
  And path buildingId1
  When method delete
  Then status 204

@building @regression
Scenario: Delete a Building
  Validate the whether we are able to delete a building

  Given url '/building'
  Given request {"address":{"address":"2100 Ross ave","city":"Dallas","postcode":"75063","countryId":"62e63c67-1079-433d-a63c-671079833d91","stateId":"65481cc0-e448-4845-881c-c0e448e8456f","timezoneId":"86516db7-43db-4b28-916d-b743dbeb2876","countryCode":"US","country":"US","stateCode":"TX","state":"Texas","timezone":"America/Chicago","currencyCode":"USD","currencyName":"US Dollar"},"buildingEntry":{"facilityStatus":"open"},"buildingInfo":{"overview":"Test building1","buildingContactNumber":"+1 1800180010"},"customerId":"3310d814-0e32-46ba-90d8-140e3216ba81","geographyIds":{"countrySpaceId":"a0f93e81-639f-4dd2-b93e-81639f0dd2b6","regionSpaceId":"87357b08-22af-400e-b57b-0822af600e95","stateSpaceId":"6249f669-fac8-4511-89f6-69fac845110a"},"location":{"gpsCoordinates":{"latitude":"12.93493","longitude":"24.95939"}},"name":"#(buildingName)","parentSpaceId":"87357b08-22af-400e-b57b-0822af600e95","space":{"mapSpaceXRefId":"TEST-BUILDING2"},"status":"Active","type":"Venue","buildingSize":"2000","mapSpaceXRefId":"TEST-BUILDING2"}
  Given request.name = random("Host HQ")
  Given request.space.mapSpaceXRefId = random("HOSTHQ")
  When method post
  When wait for 2 seconds
  Then status 201
  And def buildingId1 = response.buildingId
  And match response.buildingId == "#notnull"
  And match response.geographyIds == { "regionSpaceId": "#notnull","countrySpaceId": "#notnull", "stateSpaceId": "#notnull"}
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}

  Given url '/building/'
  And path buildingId1
  When method get
  When wait for 2 seconds
  Then status 200
  And match response.geographyIds == { "regionSpaceId": "#notnull","countrySpaceId": "#notnull", "stateSpaceId": "#notnull"}
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}

  Given url '/building/'
  And path buildingId1
  When method delete
  Then status 204

@building @regression
Scenario: Restore a Building
  Validate the whether we are restore the delete a building

  Given url '/building'
  Given request {"address":{"address":"2100 Ross ave","city":"Dallas","postcode":"75063","countryId":"62e63c67-1079-433d-a63c-671079833d91","stateId":"65481cc0-e448-4845-881c-c0e448e8456f","timezoneId":"86516db7-43db-4b28-916d-b743dbeb2876","countryCode":"US","country":"US","stateCode":"TX","state":"Texas","timezone":"America/Chicago","currencyCode":"USD","currencyName":"US Dollar"},"buildingEntry":{"facilityStatus":"open"},"buildingInfo":{"overview":"Test building1","buildingContactNumber":"+1 1800180010"},"customerId":"3310d814-0e32-46ba-90d8-140e3216ba81","geographyIds":{"countrySpaceId":"a0f93e81-639f-4dd2-b93e-81639f0dd2b6","regionSpaceId":"87357b08-22af-400e-b57b-0822af600e95","stateSpaceId":"6249f669-fac8-4511-89f6-69fac845110a"},"location":{"gpsCoordinates":{"latitude":"12.93493","longitude":"24.95939"}},"name":"#(buildingName)","parentSpaceId":"87357b08-22af-400e-b57b-0822af600e95","space":{"mapSpaceXRefId":"TEST-BUILDING2"},"status":"Active","type":"Venue","buildingSize":"2000","mapSpaceXRefId":"TEST-BUILDING2"}
  Given request.name = random("Host HQ")
  Given request.space.mapSpaceXRefId = random("HOSTHQ")
  When method post
  Then status 201
  And def buildingId1 = response.buildingId
  And match response.buildingId == "#notnull"
  And match response.geographyIds == { "regionSpaceId": "#notnull","countrySpaceId": "#notnull", "stateSpaceId": "#notnull"}
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}

  Given url '/building/'
  And path buildingId1
  When method delete
  Then status 204

  Given url '/building'
  And path buildingId1
  And path restore
  Given request { "status": "Active" }
  When method put
  Then status 200

  Given url '/building/'
  And path buildingId1
  When method get
  Then status 200
  And def buildingId = response.buildingId
  And match response.geographyIds == { "regionSpaceId": "#notnull","countrySpaceId": "#notnull", "stateSpaceId": "#notnull"}
  And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull"}
  And match response.status == "Active"


@building @regression
Scenario Outline: Find all Buildings
  Validate the whether we are able to finfd all the buildings

  Given url '/building/?parentSpaceId=<parentSpaceId>'
  When method get
  When wait for 15 seconds
  Then status 200
  And match response.buildingList == "#array"
  
Examples: 
  | parentSpaceId                   | 
  | 3310d814-0e32-46ba-90d8-140e3216ba81     |

@building @regression
Scenario Outline: Find Building Space Details By Id
  Validate the whether we are able to Find building space details by Id

  Given url '/building'
  Given request {"address":{"address":"2100 Ross ave","city":"Dallas","postcode":"75063","countryId":"62e63c67-1079-433d-a63c-671079833d91","stateId":"65481cc0-e448-4845-881c-c0e448e8456f","timezoneId":"86516db7-43db-4b28-916d-b743dbeb2876","countryCode":"US","country":"US","stateCode":"TX","state":"Texas","timezone":"America/Chicago","currencyCode":"USD","currencyName":"US Dollar"},"buildingEntry":{"facilityStatus":"open"},"buildingInfo":{"overview":"Test building1","buildingContactNumber":"+1 1800180010"},"customerId":"3310d814-0e32-46ba-90d8-140e3216ba81","geographyIds":{"countrySpaceId":"a0f93e81-639f-4dd2-b93e-81639f0dd2b6","regionSpaceId":"87357b08-22af-400e-b57b-0822af600e95","stateSpaceId":"6249f669-fac8-4511-89f6-69fac845110a"},"location":{"gpsCoordinates":{"latitude":"12.93493","longitude":"24.95939"}},"name":"#(buildingName)","parentSpaceId":"87357b08-22af-400e-b57b-0822af600e95","space":{"mapSpaceXRefId":"TEST-BUILDING2"},"status":"Active","type":"Venue","buildingSize":"2000","mapSpaceXRefId":"TEST-BUILDING2"}
  Given request.name = random("Host HQ")
  Given request.space.mapSpaceXRefId = random("HOSTHQ")
  When method post
  Then status 201
  And def buildingId1 = response.buildingId
  And match response.buildingId == "#notnull"
  
  Given url '/building/ids/'
  And path buildingId1
  When method get
  When wait for 5 seconds
  Then status 200
  And match response[0].buildingEntry.facilityStatus == "#string"
  And match response[0].geographyIds == { "regionSpaceId": "#notnull","countrySpaceId": "#notnull", "stateSpaceId": "#notnull"}
  And match response[0].customerId == "#notnull"
  And match response[0].id == "#notnull"

Examples: 
  | parentSpaceId                   | 
  | 3310d814-0e32-46ba-90d8-140e3216ba81     |

@building @regression
Scenario Outline: Find Building Location By Customer Id
  Validate the whether we are able to Find building location info by customerId

  Given url '/building/location?customerId=<customerId>'
  When method get
  Then status 200
  And match response.[0].id == "#notnull"
  And match response.[0].name == "#string"
  And match response.[0].mapEnabled == "#boolean"

Examples: 
  | customerId                   | 
  | 3310d814-0e32-46ba-90d8-140e3216ba81     |

@building @regression
Scenario: Validate the building creation conflicts
  Validate the whether we are able to create a building with same buildingName and with mapSpaceXRefId

  Given url '/building'
  Given request {"address":{"address":"2100 Ross ave","city":"Dallas","postcode":"75063","countryId":"62e63c67-1079-433d-a63c-671079833d91","stateId":"65481cc0-e448-4845-881c-c0e448e8456f","timezoneId":"86516db7-43db-4b28-916d-b743dbeb2876","countryCode":"US","country":"US","stateCode":"TX","state":"Texas","timezone":"America/Chicago","currencyCode":"USD","currencyName":"US Dollar"},"buildingEntry":{"facilityStatus":"open"},"buildingInfo":{"overview":"Test building1","buildingContactNumber":"+1 1800180010"},"customerId":"3310d814-0e32-46ba-90d8-140e3216ba81","geographyIds":{"countrySpaceId":"a0f93e81-639f-4dd2-b93e-81639f0dd2b6","regionSpaceId":"87357b08-22af-400e-b57b-0822af600e95","stateSpaceId":"6249f669-fac8-4511-89f6-69fac845110a"},"location":{"gpsCoordinates":{"latitude":"12.93493","longitude":"24.95939"}},"name":"Host HQ","parentSpaceId":"87357b08-22af-400e-b57b-0822af600e95","space":{"mapSpaceXRefId":"HOSTHQ"},"status":"Active","type":"Venue","buildingSize":"2000","mapSpaceXRefId":"HOSTHQ"}
  When method post
  Then status 409

@building @regression
Scenario Outline: Validate the find the building by invalid ID
  Get the building by invalid ID

  Given url '/building'
  And path <buildingId>
  When method get
  When wait for 2 seconds
  Then status 404

Examples: 
  | buildingId                   | 
  | 83559b06-7984-4c38-ae49-9a5f68c58ee4     |

@building @regression
Scenario Outline: Validate the Building Location information with invalid building ID
Get the building info location info 
  
  Given url '/building/location'
  And path <buildingId>
  When method get
  When wait for 2 seconds
  Then status 404

Examples:
  | buildingId                   | 
  | 3310d814-0e32-46ba-90d8-140e3216ba81     |