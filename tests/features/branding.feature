Feature: All the branding API's will be consumed through this config service. Branding API's will be configured through portal application by using these API's. It is configured at customer and building level. Once it is configured through portal , the end user can see different font, texts etc through HOST app.

  @branding @regression
  Scenario: Find All Brandings
    Validate whether we are able to Find All Branding Collections

    Given url '/config/branding'
    And method get
    When wait for 2 seconds
    Then status 200
    And match response.[0].id == "#uuid"
    And match response.[0].buttonTypes == "#array"
    And match response.[0].iosFonts == "#array"
    And match response.[0].androidFonts == "#array"
    And match response.[0].icons == "#array"
    And match response.[0].cardStyles == "#array"

  