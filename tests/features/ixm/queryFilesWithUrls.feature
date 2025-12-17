@ixm @file @query
Feature: Query Files with Azure Blob URLs

  Scenario: List all files to find ones with Azure Blob Storage URLs
    Given url '/file?buildingId=LUS140664'
    When method get
    Then status 200
    And print response
    
  Scenario: Query occupancy files to find ones with URLs
    Given url '/file?buildingId=LUS140664&type=OCCUPANCY'
    When method get
    Then status 200
    And print response
    
  Scenario: Check specific file details
    Given url '/file/692552971816ab388546e94f'
    When method get
    Then status 200
    And print response
