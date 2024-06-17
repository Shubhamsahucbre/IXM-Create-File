Feature: DomainConfig service
All the app domainconfig API's will be consumed through this service. These API's will be consumed by mobile/portal applications.

@domainConfig @regression
Scenario: Fetch all collections
  Validate the whether we are able to Fetch all collections

  Given url '/domainconfig'
  When method get
  Then status 200
  And match response == "#array"
  And match response[0].portalProviderUri == "#string"
  And match response[0].portalClientId == "#string"
  And match response[0].providerUri == "#string"
  And match response[0].grantEndpoint == "#string"
  And match response[0].clientId == "#string"
  And match response[0].scope == "#string"
  And match response[0].policy == "#string"
  And match response[0].androidClientId == "#string"

  And match response[0].iosClientId == "#string"
  And match response[0].androidRedirectUri == "#string"
  And match response[0].iosRedirectUri == "#string"
  And match response[0].adapterName == "#string"

  And match response[0].providerName == "#string"
  And match response[0].providerId == "#uuid"
  And match response[0].adapterName == "#string"

@domainConfig @regression
Scenario: Fetch a collection by id
  Validate the whether we are able to Fetch a collection by id

  Given url '/domainconfig'
  When method get
  Then status 200
  And match response == "#array"
  Given url '/domainconfig'
  And path response[0].domainId
  When method get
  Then status 200

  And match response.portalProviderUri == "#string"
  And match response.portalClientId == "#string"
  And match response.providerUri == "#string"
  And match response.grantEndpoint == "#string"
  And match response.clientId == "#string"
  And match response.scope == "#string"
  And match response.policy == "#string"
  And match response.androidClientId == "#string"

  And match response.iosClientId == "#string"
  And match response.androidRedirectUri == "#string"
  And match response.iosRedirectUri == "#string"
  And match response.adapterName == "#string"

  And match response.providerName == "#string"
  And match response.providerId == "#uuid"
  And match response.adapterName == "#string"

@domainConfig @regression
Scenario Outline: Validate the domain configs
  Validate the domain config, client ID and provider name for the client

  Given url '/domainconfig/domain/?domainname=<domainName>'
  When method get
  When wait for 2 seconds
  Then status 200
  And match response == { "domainId": "#notnull" }
  And match response.domainId == "#uuid"

  And match response.portalProviderUri == "#string"
  And match response.portalClientId == "#string"
  And match response.providerUri == "#string"
  And match response.grantEndpoint == "#string"
  And match response.clientId == "#string"
  And match response.scope == "#string"
  And match response.policy == "#string"
  And match response.androidClientId == "#string"

  And match response.iosClientId == "#string"
  And match response.androidRedirectUri == "#string"
  And match response.iosRedirectUri == "#string"
  And match response.adapterName == "#string"

  And match response.providerName == "#string"
  And match response.providerId == "#uuid"
  And match response.adapterName == "#string"

  Examples:
  | domainName |
  | cbre.com   |