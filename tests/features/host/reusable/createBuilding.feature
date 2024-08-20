Feature: Create a test building
  @reusable
  Scenario Outline: Validate the create a new building
    Given url '/building'
    Given request {"address":{"address":"2100 Ross ave","city":"Dallas","postcode":"75063","countryId":"62e63c67-1079-433d-a63c-671079833d91","stateId":"65481cc0-e448-4845-881c-c0e448e8456f","timezoneId":"86516db7-43db-4b28-916d-b743dbeb2876","countryCode":"US","country":"US","stateCode":"TX","state":"Texas","timezone":"America/Chicago","currencyCode":"USD","currencyName":"US Dollar"},"buildingEntry":{"facilityStatus":"open"},"buildingInfo":{"overview":"Test building1","buildingContactNumber":"+1 1800180010"},"customerId":"3310d814-0e32-46ba-90d8-140e3216ba81","geographyIds":{"countrySpaceId":"a0f93e81-639f-4dd2-b93e-81639f0dd2b6","regionSpaceId":"87357b08-22af-400e-b57b-0822af600e95","stateSpaceId":"6249f669-fac8-4511-89f6-69fac845110a"},"location":{"gpsCoordinates":{"latitude":"12.93493","longitude":"24.95939"}},"name":"#(buildingName)","parentSpaceId":"87357b08-22af-400e-b57b-0822af600e95","space":{"mapSpaceXRefId":"TEST-BUILDING2"},"status":"Active","type":"Venue","buildingSize":"2000","mapSpaceXRefId":"TEST-BUILDING2"}
    Given I randomize the building request for "buildingName", "mapSpaeXRefId" field
    When method post
    When wait for 2 seconds
    Then status 201
    And match response.buildingId == "#notnull"