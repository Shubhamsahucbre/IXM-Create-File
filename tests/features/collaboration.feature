Feature: Collaboration
All the people collaberation APi's will be consumed through this service. All the API's will be consumed by mobile/portal applications. The end user can perform the read/write/update/delete operations to collaberate people as per requirement

@collaboration @regression1
Scenario Outline: Find People Collaboration
  Validate the whether we are able to Find People Collaboration Collections
  
  Given def randomDate = function() { var start = new Date(2022, 0, 1).getTime(); var end = new Date(2023, 0, 1).getTime();var date = new Date(start + Math.random() * (end - start));return date.toISOString().split('T')[0]; // Returns date in 'YYYY-MM-DD' format }
  Given def reservationDate = randomDate()
  Given url '/people/collaboration?buildingId=<buildingId>&reservationDate=<reservationDate>'
  When method get
  Then status 200
  Then match response == "#notnull"

  Examples:
    | buildingId                   | reservationDate                   |
    | 83559b06-7981-4c38-ae49-9a5f68c58ee4 | 2024-07-23T15:58:17.000Z |