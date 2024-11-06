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

# Example of a dummy scenario with latest framework features new random(<optional_prefix>) keyword for handling dynamic values in the request.
Scenario: Dummy Scenario
  Given url '/dummy'
  Given request {"name":"Dummy Name","id":"dummy123"}
  Given request.name = random("Dummy Name")
  Given request.id = random("dummy")
  When method post
  Then status 200
  And match response.name == "#string"
  And match response.id == "#string"