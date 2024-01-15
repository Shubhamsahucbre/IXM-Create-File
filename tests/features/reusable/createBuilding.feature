Feature: Create a test building
  @reusable1
  Scenario Outline: Validate the create a new building
    Given url '/building/'
    Given request 
    When method post
    Then status 201

      Examples: 
      | payload                   | 
      | createBuilding.json     |