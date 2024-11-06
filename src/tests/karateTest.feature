Feature: internal testing for Karate steps

  Scenario: my dummy scenario
    Given url '/user/init'
    When method get
    Then status 200
    Then match response ==
      | firstName       | Host        |
      | lastName        | #string     |
      | onBoarded       | #boolean    |
      | loginHistory[0] | #notnull    |
    Then match response == {"firstName": "Host"}
    Then match response ==
    """
      {"lastName": "Test"}
    """
    Then match response.firstName == 'Host'
    Given def firstName = response.firstName
    Then match firstName == 'Host'
    Given url '/user/#(response.id)#'
    When method get
    Then match response == {"firstName": "Host"}

  Scenario: my dummy scenario2
    Given url '/user/init'
    Given headers {"api-version": "3.0"}
    When method get
    Then status 500
    Then match response.message == 'Please set the correct api-version for the request!'
    Given request.test = random()
