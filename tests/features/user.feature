Feature: User service
  User service feature

  @azure
  Scenario: lookup user from authorization tokens
    App initializes by looking up current user based on his auth token

    Given url '/user/init'
    When method get
    Then status 200
    And match response == { "id": "#notnull" }
    And match response.id == "#uuid"
    And match response ==
      | firstName             | Test      |
      | lastName              | host      |
      | auditInfo.createDate  | #null     |
    Given path response.id