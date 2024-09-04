Feature: Dummy IXM demo feature
Demo service feature

@ixm
Scenario: Test user init endpoint
  Given url '/identity/init'
  When method get
  Then status 200

@ixm
Scenario: Test user init endpoint
  Given url '/identity/init'
  When method get
  Then status 200