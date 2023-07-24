Feature: Clear current day's bookings for test user in booking service

  @reusable
  Scenario: Delete user bookings from start of day to end of day
    Given url '/booking/userschedule/?spacesVersion=2.0&startTime=#(date.startOfDay())#&endTime=#(date.endOfDay())#'
    When method get
    Then status 200
    Given url '/booking'
    When method delete
    Then status 200