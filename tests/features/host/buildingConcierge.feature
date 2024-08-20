Feature: Building Concierge Service
All concierge of the building related api's exposed from this service. concierge information of the buildings will be displays in mobile application. Using these API's, a customer can perform read/write operations of concierge of the buildings as per the need/requirement with the help of HOST platform.
 
  @buildingConcierge @regression
  Scenario Outline: Validate the Find All Concierge
    Validate the Find All Concierge for a building based on building ID

    Given url '/building/<buildingId>/concierge'
    When method get
    Then status 200
    And match response[0].auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
    And match response[0].buildingId == "<buildingId>"
    And match response[0].id == "#uuid"
    And match response[0].customerId == "#uuid"
    And match response[0].name == "#string"

    Examples: 
      | buildingId                   | 
      | 83559b06-7981-4c38-ae49-9a5f68c58ee4     |

    @buildingConcierge @regression
    Scenario Outline: Create the Building concierge
      Validate the whether we are able to Create Building concierge
    
      Given url '/building/<buildingId>/concierge'
      Given form field concierge = {"mobilePrefix_CallNumber":"+1","mobilePrefix_TextNumber":"+1","name":"Laundry","description":"Laundry at your call","moreInformationHtml":"<p>Laundry at your call</p>","contactCallNumber":"+1 9090909090","contactTextNumber":"+1 9090909090","contactEmail":"test@cbre.com","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/buildingcontainer/e1bdd28e4d414087e07aa69c359cb30d.jpeg","buildingId":"<buildingId>","displayOrder":"5","additionalImages":[]}
      When method post
      When wait for 2 seconds
      Then status 201
      Given url '/building/<buildingId>/concierge'
      And path response.id
      Given request {}
      When method get
      Then status 200
      And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
      And match response.buildingId == "<buildingId>"
      And match response.id == "#uuid"
      And match response.customerId == "#uuid"
      And match response.name == "#string"
    
      Examples: 
      | buildingId                   | 
      | 83559b06-7981-4c38-ae49-9a5f68c58ee4     |

    @buildingConcierge @regression
    Scenario Outline: Find a Building concierge by Id
      Validate the whether we are able to find a Building concierge by ID
    
      Given url '/building/<buildingId>/concierge'
      Given form field concierge = {"mobilePrefix_CallNumber":"+1","mobilePrefix_TextNumber":"+1","name":"Laundry","description":"Laundry at your call","moreInformationHtml":"<p>Laundry at your call</p>","contactCallNumber":"+1 9090909090","contactTextNumber":"+1 9090909090","contactEmail":"test@cbre.com","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/buildingcontainer/e1bdd28e4d414087e07aa69c359cb30d.jpeg","buildingId":"<buildingId>","displayOrder":"5","additionalImages":[]}
      When method post
      When wait for 2 seconds
      Then status 201
      Given url '/building/<buildingId>/concierge'
      And path response.id
      Given request {}
      When method get
      Then status 200
      And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
      And match response.buildingId == "<buildingId>"
      And match response.id == "#uuid"
      And match response.customerId == "#uuid"
      And match response.name == "#string"
    
      Examples: 
      | buildingId                   | 
      | 83559b06-7981-4c38-ae49-9a5f68c58ee4     |

    @buildingConcierge @regression
    Scenario Outline: Update the Building concierge
      Validate the whether we are able to update an existing Building concierge
    
      Given url '/building/<buildingId>/concierge'
      Given form field concierge = {"mobilePrefix_CallNumber":"+1","mobilePrefix_TextNumber":"+1","name":"Laundry","description":"Laundry at your call","moreInformationHtml":"<p>Laundry at your call</p>","contactCallNumber":"+1 9090909090","contactTextNumber":"+1 9090909090","contactEmail":"test@cbre.com","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/buildingcontainer/e1bdd28e4d414087e07aa69c359cb30d.jpeg","buildingId":"<buildingId>","displayOrder":"5","additionalImages":[]}
      When method post
      When wait for 2 seconds
      Then status 201
      Given url '/building/<buildingId>/concierge'
      And path response.id
      Given request {}
      When method get
      Then status 200
      And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
      And match response.buildingId == "<buildingId>"
      And match response.id == "#uuid"
      And match response.customerId == "#uuid"
      And match response.name == "#string"
    
      Given url '/building/<buildingId>/concierge'
      Given form field concierge = {"mobilePrefix_CallNumber":"+1","mobilePrefix_TextNumber":"+1","name":"Test Laundry","description":"Test - Upadate - Laundry at your call","moreInformationHtml":"<p>Update - Laundry at your call</p>","contactCallNumber":"+1 9090909090","contactTextNumber":"+1 9090909090","contactEmail":"test22@cbre.com","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/buildingcontainer/e1bdd28e4d414087e07aa69c359cb30d.jpeg","buildingId":"<buildingId>","displayOrder":"5","additionalImages":[]}
      And path response.id
      When method put
      Then status 200
      And match response.auditInfo == { "createDate": "#notnull","createdBy": "#notnull", "lastModifiedBy": "#notnull", "lastModifiedDate": "#notnull" }
      And match response.buildingId == "<buildingId>"
      And match response.id == "#uuid"
      And match response.customerId == "#uuid"
      And match response.name == "#string"
     
      Examples: 
      | buildingId                   | 
      | 83559b06-7981-4c38-ae49-9a5f68c58ee4     |
  
    @buildingConcierge @regression
    Scenario Outline: Delete an existing Building concierge
      Validate the whether we are able to delete Building concierge
    
      Given url '/building/<buildingId>/concierge'
      Given form field concierge = {"mobilePrefix_CallNumber":"+1","mobilePrefix_TextNumber":"+1","name":"Laundry","description":"Laundry at your call","moreInformationHtml":"<p>Laundry at your call</p>","contactCallNumber":"+1 9090909090","contactTextNumber":"+1 9090909090","contactEmail":"test@cbre.com","imageUrl":"https://hostcontentrepodev.blob.core.windows.net/buildingcontainer/e1bdd28e4d414087e07aa69c359cb30d.jpeg","buildingId":"<buildingId>","displayOrder":"5","additionalImages":[]}
      When method post
      When wait for 2 seconds
      Then status 201
      Given url '/building/<buildingId>/concierge'
      And path response.id
      Given request {}
      When method delete
      Then status 204
    
      Examples: 
      | buildingId                   | 
      | 83559b06-7981-4c38-ae49-9a5f68c58ee4     |