Feature: All device related api's exposed from this service. All device details will be configured through portal.
Device service feature

  @device @regression
  Scenario: Find All Devices
    Validate whether the user is able to find all Devices

    Given url '/customer'
    When method get
    When wait for 2 seconds
    Then status 200
    And def parentSpaceId = response[0].id
    Given url '/device/?parentSpaceId=#(parentSpaceId)'
    When method get
    When wait for 6 seconds
    Then status 200
    And def deviceId = response[0].id
    And match response == "#array"
    And match response[0].id == "#uuid"
    And match response[0].name == "#string"
    And match response[0].customerId == "#uuid"
    And match response[0].parentSpaceId == "#uuid"
    And match response[0].spaceId == "#uuid"
    And match response[0].spaceType == "#string"
    And match response[0].buildingId == "#uuid"
    And match response[0].floorId == "#uuid"