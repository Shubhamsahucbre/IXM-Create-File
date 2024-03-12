Feature: Status Feed service
All status feed APi's will be consumed through this service. The availability of spaces based of different inputs will be consumed through mobile applications. The status feed API's will find the availabilities of different booking adapters based on headers via booking service. The user can perform only read operation as per requirement with the help of HOST platform

  @statusFeed @regression1
  Scenario Outline: Validate the Find Status Feed of spacetype - Room By using Floor Space Ids
    Validate the status feed of the spacetype Room on the floor by using the space Ids

    Given url '/status-feed'
    And path ?spaceType=<spaceType>&leafSpaceTypes=<leafSpaceTypes>&spaceIds=<spaceIds>
    When method get
    Then status 200
    And match response.parentSpacesFeed[0].spaceId == "<spaceIds>"
    And match response.parentSpacesFeed[0].spaceType == "<spaceType>"
    And match response.parentSpacesFeed[0].leafSpacesFeed[0].spaceId == "#uuid"
    And match response.parentSpacesFeed[0].leafSpacesFeed[0].spaceType == "<leafSpaceTypes>"
    And match response.parentSpacesFeed[0].leafSpacesFeed[0].isActive == "#boolean"
    And match response.parentSpacesFeed[0].leafSpacesFeed[0].isReservable == "#boolean"
    And match response.parentSpacesFeed[0].leafSpacesFeed[0].currentBookingStatus == "#string"
    And match response.parentSpacesFeed[0].leafSpacesFeed[0].isMotionPrivate == "#boolean"

    Examples: 
      | spaceType                   |leafSpaceTypes                   |spaceIds                   | 
      | Floor     | Room     | afa6b0a3-7890-4f3d-a6b0-a378901f3d1c     |


    @statusFeed @regression1
    Scenario Outline: Validate the Find Status Feed of spacetype - Desk By using Floor Space Ids
      Validate the status feed of the spacetype WorkArea on the floor by using the space Ids
  
      Given url '/status-feed'
      And path ?spaceType=<spaceType>&leafSpaceTypes=<leafSpaceTypes>&spaceIds=<spaceIds>
      When method get
      Then status 200
      And match response.parentSpacesFeed[0].spaceId == "<spaceIds>"
      And match response.parentSpacesFeed[0].spaceType == "<spaceType>"
      And match response.parentSpacesFeed[0].leafSpacesFeed[0].spaceId == "#uuid"
      And match response.parentSpacesFeed[0].leafSpacesFeed[0].spaceType == "<leafSpaceTypes>"
      And match response.parentSpacesFeed[0].leafSpacesFeed[0].isActive == "#boolean"
      And match response.parentSpacesFeed[0].leafSpacesFeed[0].isReservable == "#boolean"
      And match response.parentSpacesFeed[0].leafSpacesFeed[0].currentBookingStatus == "#string"
      And match response.parentSpacesFeed[0].leafSpacesFeed[0].isMotionPrivate == "#boolean"
  
      Examples: 
        | spaceType                   |leafSpaceTypes                   |spaceIds                   | 
        | Floor     | Desk     | 638f4a37-8616-419e-8f4a-378616319eb2     |


    @statusFeed @regression1
    Scenario Outline: Validate the the status feed for a Desk of a Desk Area on the floor
      Validate the status feed of a Desk of a DeskArea on the floor
  
      Given url '/status-feed'
      And path ?isFullAvailability=<isFullAvailability>&parentType=<parentType>&spaceType=<spaceType>&parentId=<parentId>&compact=<compact>&spaceIds=<spaceIds>
      When method get
      Then status 200
      And match response.leafSpacesFeed[0].spaceId == "<spaceIds>"
      And match response.leafSpacesFeed[0].spaceType == "<spaceType>"
      And match response.leafSpacesFeed[0].bookingEmail == "#string"
      And match response.leafSpacesFeed[0].spaceId == "#uuid"
      And match response.leafSpacesFeed[0].isActive == "#boolean"
      And match response.leafSpacesFeed[0].isReservable == "#boolean"
      And match response.leafSpacesFeed[0].currentBookingStatus == "#string"
      And match response.leafSpacesFeed[0].isMotionPrivate == "#boolean"
      And match response.leafSpacesFeed[0].availabilityStatusList == "#array"

      Examples: 
        | parentType                   |spaceIds                   |spaceType                   |parentId                   |compact                   |isFullAvailability                   |
        | DeskArea     | a89d15b1-8129-4e63-9d15-b181291e63be     | Desk     | cfaf6fc7-2619-46db-af6f-c7261916db65     | true     | true     |


      @statusFeed @regression1
      Scenario Outline: Validate the the status feed for a Conference Room of a floor by using spaceIds
        Validate the status feed of a Conference Room on the floor
    
        Given url '/status-feed'
        And path ?isFullAvailability=<isFullAvailability>&parentType=<parentType>&spaceType=<spaceType>&parentId=<parentId>&compact=<compact>&spaceIds=<spaceIds>
        When method get
        Then status 200
        And match response.leafSpacesFeed[0].spaceId == "<spaceIds>"
        And match response.leafSpacesFeed[0].spaceType == "<spaceType>"
        And match response.leafSpacesFeed[0].bookingEmail == "#string"
        And match response.leafSpacesFeed[0].spaceId == "#uuid"
        And match response.leafSpacesFeed[0].isActive == "#boolean"
        And match response.leafSpacesFeed[0].isReservable == "#boolean"
        And match response.leafSpacesFeed[0].currentBookingStatus == "#string"
        And match response.leafSpacesFeed[0].isMotionPrivate == "#boolean"
        And match response.leafSpacesFeed[0].availabilityStatusList == "#array"
  
        Examples: 
          | parentType                   |spaceIds                   |spaceType                   |parentId                   |compact                   |isFullAvailability                   |
          | Floor     | b2b2dbdd-e4e2-4a1e-b2db-dde4e2fa1ee6     | Room     | afa6b0a3-7890-4f3d-a6b0-a378901f3d1c     | true     | true     |


      @statusFeed @regression1
      Scenario Outline: Validate the the status feed for a Conference Room of a floor by using spaceIds
        Validate the status feed of a Conference Room on the floor
    
        Given url '/status-feed'
        And path ?isFullAvailability=<isFullAvailability>&parentType=<parentType>&spaceType=<spaceType>&parentId=<parentId>&compact=<compact>&spaceIds=<spaceIds>
        When method get
        Then status 200
        And match response.leafSpacesFeed[0].spaceId == "<spaceIds>"
        And match response.leafSpacesFeed[0].spaceType == "<spaceType>"
        And match response.leafSpacesFeed[0].bookingEmail == "#string"
        And match response.leafSpacesFeed[0].spaceId == "#uuid"
        And match response.leafSpacesFeed[0].isActive == "#boolean"
        And match response.leafSpacesFeed[0].isReservable == "#boolean"
        And match response.leafSpacesFeed[0].currentBookingStatus == "#string"
        And match response.leafSpacesFeed[0].isMotionPrivate == "#boolean"
        And match response.leafSpacesFeed[0].availabilityStatusList == "#array"
  
        Examples: 
          | parentType                   |spaceIds                   |spaceType                   |parentId                   |compact                   |isFullAvailability                   |
          | Floor     | b2b2dbdd-e4e2-4a1e-b2db-dde4e2fa1ee6     | Room     | afa6b0a3-7890-4f3d-a6b0-a378901f3d1c     | true     | true     |

      
    @statusFeed @regression1
    Scenario Outline: Validate the the status feed for a Desk with invalid spaceIds
      Validate the status feed of a Desk of a DeskArea on the floor with invalid spaceIds
  
      Given url '/status-feed'
      And path ?isFullAvailability=<isFullAvailability>&parentType=<parentType>&spaceType=<spaceType>&parentId=<parentId>&compact=<compact>&spaceIds=<spaceIds>
      When method get
      Then status 200
      And match response == 
      """
      {
          "leafSpacesFeed": []
      }
      """
    
      Examples: 
        | parentType                   |spaceIds                   |spaceType                   |parentId                   |compact                   |isFullAvailability                   |
        | DeskArea     | a89d15b1-8129-4e63-9d15-b181291e63b1e     | Desk     | cfaf6fc7-2619-46db-af6f-c7261916db65     | true     | true     |

      @statusFeed @regression1
      Scenario Outline: Validate the the status feed response when the spaceType is invalid
        Validate the status feed of a invalid spacetype of a DeskArea on the floor
    
        Given url '/status-feed'
        And path ?isFullAvailability=<isFullAvailability>&parentType=<parentType>&spaceType=<spaceType>&parentId=<parentId>&compact=<compact>&spaceIds=<spaceIds>
        When method get
        Then status 400
        And match response == 
        """
        {
          "errorCode": "400",
          "message": "Invalid Space Type. StatusFeed is not available for given space type.",
          "httpStatus": "BAD_REQUEST",
          "traceId": "null"
        }
        """
      
        Examples: 
          | parentType                   |spaceIds                   |spaceType                   |parentId                   |compact                   |isFullAvailability                   |
          | DeskArea     | a89d15b1-8129-4e63-9d15-b181291e63be     | DESK     | cfaf6fc7-2619-46db-af6f-c7261916db65     | true     | true     |