Feature: Status Feed services

  @debug
  Scenario Outline: Set sensor default values, move to background
    Given url '/space/searchProperties'
    Given request {"propertyKey": "mapSpaceCrossRefId", "propertyValues": ["2100ROSS-17TH-DA1-DESK2"]}
    When method post
    Given url '/device/?spaceId=#(response[0].spaceId)#'
    When method get
    Given def hardwareId = response[0].sensors[0].hardwareId
    Given url '/xysense-v2/webhook'
    Given request <payload>
    Given headers {"x-api-key": "process.env.SENSOR_WEBHOOK_API_KEY"}
    When method post
    When wait for 2 seconds
    Then status 200
    Then match response.ack == 'true'
  Examples: 
    | payload                     | 
    | xysensorUnoccupied.json     |