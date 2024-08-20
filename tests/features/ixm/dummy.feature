Feature: Dummy IXM demo feature
Demo service feature

@demo
Scenario: lookup google

  Given url 'https://www.google.com'
  When method get
  Then status 200