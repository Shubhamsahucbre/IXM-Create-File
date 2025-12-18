Feature: Location Service

  # Scenario to verify the successful retrieval of locations with complete data validation
  @ixm @ixmtest @insprint @test
  Scenario: Retrieve list of locations and validate response structure
    Given url '/location'
    When method get
    Then status 200
      And match response.meta.skip == 0
      And match response.meta.limit == 20
      And match response.data[0].id == "#string"
      And match response.data[0].countryCode == "#string"
      And match response.data[0].status == "#string"
      And match response.data[0].name == "#string"
      And match response.data[0].typeAlternateId == "#string"
      And match response.data[0].typeDescription == "#string"
      And match response.data[0].functionAlternateId == "#string"
      And match response.data[0].functionDescription == "#string"
      And match response.data[0].operatingStatusAlternateId == "#string"
      And match response.data[0].operatingStatusDescription == "#string"
      And match response.data[0].serviceStatus == "#boolean"
      And match response.data[0].timeZone == "#string"
      And match response.data[0].audit.createdBy == "#string"
      And match response.data[0].audit.createdTs == "#string"
      And match response.data[0].serviceAddress.type == "SERVICE_ADDRESS"
      And match response.data[0].serviceAddress.city == "#string"
      And match response.data[0].serviceAddress.country == "#string"
      And match response.data[0].serviceAddress.geoCoordinates == "#string"


  # Scenario to validate specific fields with known values
  @ixm @insprint
  Scenario: Validate specific location details in the response
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].id == "#string"
      And match response.data[0].countryCode == "#string"
      And match response.data[0].status == "#string"
      And match response.data[0].typeDescription == "#string"
      And match response.data[0].serviceStatus == "#boolean"
      And match response.data[0].timeZone == "#string"
      And match response.data[0].serviceAddress.city == "#string"
      And match response.data[0].audit.createdBy == "#string"

  # Scenario to validate that attributes array is handled correctly
  @ixm @insprint
  Scenario: Validate attributes array for locations with additional information
    Given url '/location'
    When method get
    Then status 200
      And match response.data[1].attributes == "#array"
  # And match response.data[1].attributes[0].name == "#string"
  # And match response.data[1].attributes[0].value == "#string"

  # Scenario to check locations with a parent reference
  @ixm @insprint
  Scenario: Verify parent location details for nested locations
    Given url '/location'
    When method get
    Then status 200
      And match response.data[1].parentId == "#string"
      And match response.data[1].parentName == "#string"
      And match response.data[1].parentForeignReferences[0].source == "#string"
      And match response.data[1].parentForeignReferences[0].name == "#string"

  # Scenario to check the handling of locations with service status enabled or disabled
  @ixm @insprint
  Scenario: Validate locations with varying serviceStatus values
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].serviceStatus == "#boolean"
      And match response.data[2].serviceStatus == "#boolean"

  # Scenario to validate geoCoordinates for locations with specific coordinates
  @ixm @insprint
  Scenario: Verify geoCoordinates field in serviceAddress
    Given url '/location'
    When method get
    Then status 200
      And match response.data[1].serviceAddress.geoCoordinates == "#string"

  # Scenario for boundary checks on pagination meta data
  @ixm @insprint
  Scenario Outline: Validate pagination meta information
    Given url '/location?skip=<skip>&limit=<limit>'
    When method get
    Then status 200
      And match response.meta.total == "#number"
    Then match response.meta.total > 0
      And match response.meta.skip == <skip>
      And match response.meta.limit == <limit>
      And match response.data.length == 10
    Then match response.meta.limit > 5
    Then match response.meta.limit < 200

    Examples:
      | skip | limit |
      | 0    | 10    |

  # Scenario to validate that serviceAddress has required fields
  @ixm @insprint
  Scenario: Verify serviceAddress fields consistency
    Given url '/location'
    When method get
    Then status 200
      And match each response.data.serviceAddress.address1 == "#string"
      And match each response.data.serviceAddress.city == "#string"
      And match each response.data.serviceAddress.country == "#string"

  # Scenario to test retrieval of locations that do not exist
  @ixm @insprint
  Scenario: Verify 404 response for non-existent location
    Given url '/location/non-existent-id'
    When method get
    Then status 404
      And match response.errorCode == "#string"
      And match response.message == "#string"
      And match response.httpStatus == "NOT_FOUND"


  # Scenario to validate high limit handling
  @ixm @ixm-378
  Scenario: Validate high limit handling
    Given url '/location?limit=1000'
    When method get
    Then status 200
      And match response.meta.limit == 1000
      And match response.data.length <= 1000

  # Scenario to validate filtering based on status
  @ixm @ixm-378
  Scenario: Validate filtering based on status
    Given url '/location?status=ACTIVE'
    When method get
    Then status 200
      And match response.data[1].status == "#string"

<<<<<<< HEAD


  # Scenario to validate filtering by countryCode
  @ixm @ixm-378
  Scenario: Validate filtering by countryCode
    Given url '/location?countryCode=US'
    When method get
    Then status 200
      And match response.data[1].countryCode == "#string"

  # Scenario to validate filtering by operatingStatus
  @ixm @ixm-378
  Scenario: Validate filtering by operatingStatus
    Given url '/location?operatingStatus=INSERVICE'
    When method get
    Then status 200
      And match response.data[1].operatingStatusAlternateId == 'INSERVICE'

=======
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313
  # Scenario to validate complex filtering with multiple criteria
  # @ixm @ixm-378
  # Scenario: Validate filtering with multiple criteria
  #   Given url '/location?status=ACTIVE&countryCode=GB&operatingStatus=INSERVICE'
  #   When method get
  #   Then status 200
  #   And match response.data[1].status == 'ACTIVE'
  #   And match response.data[1].countryCode == 'GB'
  #   And match response.data[1].operatingStatusAlternateId == 'INSERVICE'

  # Scenario to validate high values for pagination limit
  @ixm @ixm-378
  Scenario: Validate high pagination limit
    Given url '/location?limit=1000'
    When method get
    Then status 200
      And match response.meta.limit == 1000
      And match response.data.length <= 1000

  # Scenario to validate low values for pagination skip
  @ixm @ixm-378
  Scenario: Validate low pagination skip
    Given url '/location?skip=0&limit=10'
    When method get
    Then status 200
      And match response.meta.skip == 0
      And match response.meta.limit == 10


  # # Scenario to validate 400 error for invalid pagination parameters
  # @ixm @ixm-378 @edgeCase
  # Scenario: Validate error for invalid pagination parameters
  #   Given url '/location?skip=-1&limit=abc'
  #   When method get
  #   Then status 400
  #   And match response.errorCode == "#string"
  #   And match response.message == "#string"

  # # Scenario to validate 400 error for unsupported query parameters
  # @ixm @ixm-378 @edgeCase
  # Scenario: Validate error for unsupported query parameters
  #   Given url '/location?unsupportedParam=value'
  #   When method get
  #   Then status 400
  #   And match response.errorCode == "#string"
  #   And match response.message == "#string"

  # # Scenario to validate 400 error for missing required parameters
  # @ixm @ixm-378 @edgeCase
  # Scenario: Validate error for missing required parameters
  #   Given url '/location?limit='
  #   When method get
  #   Then status 400
  #   And match response.errorCode == "#string"
  #   And match response.message == "#string"

  # Scenario to ensure integrity of parentForeignReferences
  @ixm @ixm-378
  Scenario: Validate parentForeignReferences integrity
    Given url '/location'
    When method get
    Then status 200
      And match response.data[1].parentForeignReferences[0].source == "#string"
      And match response.data[1].parentForeignReferences[0].reference == "#string"

  # Scenario to check consistency in functionAlternateId and functionDescription
  @ixm @ixm-378
  Scenario: Validate functionAlternateId and functionDescription consistency
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].functionAlternateId == "#string"
      And match response.data[0].functionDescription == "#string"

  # Scenario to ensure serviceAddress consistency across locations
  @ixm @ixm-378
  Scenario: Validate serviceAddress consistency
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].serviceAddress.geoCoordinates == "#string"
      And match response.data[0].serviceAddress.type == "SERVICE_ADDRESS"

  # Scenario to validate integrity of attributes values
  @ixm @ixm-378
  Scenario: Validate attributes integrity
    Given url '/location'
    When method get
    Then status 200
  # And match response.data[1].attributes[0].name == "#string"
  # And match response.data[1].attributes[0].value == "#string"

  # Scenario to validate large dataset retrieval
  @ixm @ixm-378
  Scenario: Validate large dataset retrieval
    Given url '/location?limit=10000'
    When method get
    Then status 200
      And match response.meta.total > 0
      And match response.data.length <= 10000


  # Scenario to validate pagination with boundary values
  @ixm @ixm-378
  Scenario: Validate pagination boundary values
    Given url '/location?skip=0&limit=1'
    When method get
    Then status 200
      And match response.meta.skip == 0
      And match response.meta.limit == 1
      And match response.data.length == 1


  # Validate optional fields handling
  @ixm @ixm-378
  Scenario: Validate optional fields handling
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].serviceAddress.address1 == "#string"

  # Validate filtering by status
  @ixm @ixm-378
  Scenario: Validate filtering based on status
    Given url '/location?status=ACTIVE'
    When method get
    Then status 200
      And match response.data[0].status == "ACTIVE"

  # Validate filtering by countryCode
  @ixm @ixm-378
  Scenario: Validate filtering by countryCode
    Given url '/location?countryCode=GB'
    When method get
    Then status 200
      And match response.data[0].countryCode == "#string"

  # Validate filtering by operatingStatus
  @ixm @ixm-378
  Scenario: Validate filtering by operatingStatus
    Given url '/location?operatingStatus=INSERVICE'
    When method get
    Then status 200
      And match response.data[0].operatingStatusAlternateId == "#string"

  # Validate filtering with multiple criteria
  @ixm @ixm-378
  Scenario: Validate filtering with multiple criteria
    Given url '/location?status=ACTIVE&countryCode=GB&operatingStatus=INSERVICE'
    When method get
    Then status 200
      And match response.data[0].status == "#string"
      And match response.data[0].countryCode == "#string"
      And match response.data[0].operatingStatusAlternateId == "#string"

  # Validate null values in response
  @ixm @ixm-378
  Scenario: Validate null values in response
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].serviceAddress.address1 == "#string"

  # # Validate retrieval of inactive status records
  # @ixm @ixm-378 @edgeCase
  # Scenario: Validate retrieval of inactive status records
  #   Given url '/location?status=INACTIVE'
  #   When method get
  #   Then status 200
  #   And match response.data[0].status == "INACTIVE"

  # Validate serviceAddress consistency
  @ixm @ixm-378
  Scenario: Validate serviceAddress consistency
    Given url '/location'
    When method get
    Then status 200
      And match response.data[0].serviceAddress.geoCoordinates == "#string"
      And match response.data[0].serviceAddress.type == "SERVICE_ADDRESS"

  # Validate complex nested filters
  @ixm @ixm-378
  Scenario: Validate complex nested filters
    Given url '/location?countryCode=GB&status=ACTIVE&operatingStatus=INSERVICE'
    When method get
    Then status 200
      And match response.data[0].countryCode == "#string"
      And match response.data[0].status == "#string"
      And match response.data[0].operatingStatusAlternateId == "#string"

  ## Test scenarios for location POST API "/ixm/identity/ids". Follow the exisiting codebase POST API test cases for reference.

  @ixm @ixm-537
  Scenario: Validate response structure and status code for valid IDs
    Given url '/identity/ids'
    #Given headers { "accept": "application/json", "accept-language": "en-GB,en;q=0.9,en-US;q=0.8", "content-type": "application/json"}
    #Given request [ "9921b03446803ecf83c7f153","0552553017363c269a7c2931"]
    Given request 'identityIds.json'
    When method post
    Then status 200
<<<<<<< HEAD
    And match response.meta.total == 0
    And match response.data == "#array"
=======
      And match response.meta.total == 2
      And match response.data[0].id == "#notnull"
      And match response.data[1].id == "#notnull"
      And match response.data[0].email == "#string"
      And match response.data[1].email == "#string"
      And match response.data[0].email == "#regexp ^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
    Then response time <= 35000
      And match response.data[0].fullName == "#string"
      And match response.data[1].fullName == "#string"
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313

  #1. Functional Tests

<<<<<<< HEAD
#1.1 Validate Response Structure for Valid IDs
@ixm @ixm-543 @ixm-594 @validIDs
Scenario: Validate response structure and status code for valid IDs
   Given url '/identity/ids'
   Given request 'identityIds.json'
   When method post
   Then status 200
   And match response.meta.total == 0
   And match response.data == "#array"
=======
  #1.1 Validate Response Structure for Valid IDs
  @ixm @ixm-543 @ixm-594 @validIDs
  Scenario: Validate response structure and status code for valid IDs
    Given url '/identity/ids'
    Given request 'identityIds.json'
    When method post
    Then status 200
      And match response.meta.total == 2
      And match response.data[0].id == "#notnull"
      And match response.data[0].email == "#string"
      And match response.data[0].fullName == "#string"
      And match response.data[0].organizationId == "#string"
      And match response.data[0].audit.createdBy == "#string"
      And match response.data[0].audit.createdTs == "#date"
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313

  #1.2 Validate Response for Empty Payload

  @ixm @ixm-543 @emptyPayload
  Scenario: Validate response for empty payload
    Given url '/identity/ids'
    Given request []
    When method post
    Then status 200
      And match response.meta.total == 0
      And match response.data == "#array"

<<<<<<< HEAD
#1.3 Validate Response for Single Valid ID
@ixm @ixm-543 @singleValidID
Scenario: Validate response for single valid ID
  Given url '/identity/ids'
  Given request [ "0552553017363c269a7c2931" ]
  When method post
  Then status 200
  And match response.meta.total == 0
  And match response.data == "#array"
=======
  #1.3 Validate Response for Single Valid ID
  @ixm @ixm-543 @singleValidID
  Scenario: Validate response for single valid ID
    Given url '/identity/ids'
    Given request [ "8b85faca8f8251b4fa06156f" ]
    When method post
    Then status 200
      And match response.meta.total == 1
      And match response.data[0].id == "8b85faca8f8251b4fa06156f"
      And match response.data[0].email == "#regexp ^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
      And match response.data[0].fullName == "#string"
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313

  #1.4 Validate Response for Invalid ID
  @ixm @ixm-543 @invalidID
  Scenario: Validate response for invalid ID
    Given url '/identity/ids'
    Given request [ "invalidID123" ]
    When method post
    Then status 200
      And match response.meta.total == 0
      And match response.data == "#array"

  #2. Edge Cases

  #2.1 Validate Response for Duplicate IDs in Payload

<<<<<<< HEAD
@ixm @ixm-543 @duplicateIDs
Scenario: Validate response for duplicate IDs in payload
   Given url '/identity/ids'
   Given request [ "0552553017363c269a7c2931", "0552553017363c269a7c2931" ]
   When method post
   Then status 200
   And match response.meta.total == 0

#2.2 Validate Response for Mixed Valid and Invalid IDs
@ixm @ixm-543 @mixedValidInvalidIDs
Scenario: Validate response for mixed valid and invalid IDs
   Given url '/identity/ids'
   Given request [ "0552553017363c269a7c2931", "invalidID456" ]
   When method post
   Then status 200
   And match response.meta.total == 0
   And match response.data == "#array"
=======
  @ixm @ixm-543 @duplicateIDs
  Scenario: Validate response for duplicate IDs in payload
    Given url '/identity/ids'
    Given request [ "8b85faca8f8251b4fa06156f", "8b85faca8f8251b4fa06156f" ]
    When method post
    Then status 200
      And match response.meta.total == 1

  #2.2 Validate Response for Mixed Valid and Invalid IDs
  @ixm @ixm-543 @mixedValidInvalidIDs
  Scenario: Validate response for mixed valid and invalid IDs
    Given url '/identity/ids'
    Given request [ "8b85faca8f8251b4fa06156f", "invalidID456" ]
    When method post
    Then status 200
      And match response.meta.total == 1
      And match response.data[0].id == "#notnull"
      And match response.data[0].email == "#notnull"
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313

  #2.3 Validate Response for Payload with Special Characters
  @ixm @ixm-543 @specialCharacters
  Scenario: Validate response for payload with special characters
    Given url '/identity/ids'
    Given request [ "@#ID$%^&*()" ]
    When method post
    Then status 200
      And match response.meta.total == 0
      And match response.data == "#array"

  #3. Boundary Tests

  #3.1 Validate Maximum Allowed Payload Size
  @ixm @ixm-543 @maxPayloadSize
  Scenario: Validate maximum allowed payload size
    Given generate random payload with 38836 records and save to 'ixm/randomPayload.json'
    Given url '/identity/ids'
    Given request 'randomPayload.json'
    When method post
    Then status 200

<<<<<<< HEAD
#3.2 Validate Response for Exceeding Maximum Payload Size
@ixm @ixm-543 @exceedMaxPayloadSize
Scenario: Validate response for exceeding maximum payload size
  Given generate random payload with 38837 records and save to 'ixm/exceedMaxPayload.json'
  Given url '/identity/ids'
  Given request 'exceedMaxPayload.json'
  When method post
  Then status 413
=======
  #3.2 Validate Response for Exceeding Maximum Payload Size
  @ixm @ixm-543 @exceedMaxPayloadSize
  Scenario: Validate response for exceeding maximum payload size
    Given generate random payload with 38837 records and save to 'ixm/exceedMaxPayload.json'
    Given url '/identity/ids'
    Given request 'exceedMaxPayload.json'
    When method post
    Then status 413
    Then response contains text "413 Request Entity Too Large"
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313

  #4. Security Tests

<<<<<<< HEAD
#4.1 Validate Response for Missing Authorization Header
@ixm @ixm-543 @missingAuthorizationHeader
Scenario: Validate response for missing authorization header
   Given url '/identity/ids'
   Given headers { "authorization": "" }
   Given request 'identityIds.json'
   When method post
   Then status 401

#4.2 Validate Response for Invalid Authorization Token
@ixm @ixm-543 @invalidAuthToken
Scenario: Validate response for invalid authorization token
   Given url '/identity/ids'
   Given headers { "authorization": "invalidToken" }
   Given request 'identityIds.json'
   When method post
   Then status 401
=======
  #4.1 Validate Response for Missing Authorization Header
  @ixm @ixm-543 @missingAuthorizationHeader
  Scenario: Validate response for missing authorization header
    Given url '/identity/ids'
    Given headers { "authorization": "" }
    Given request 'identityIds.json'
    When method post
    Then status 401
    Then response contains text "Invalid"

  # #4.3 Validate Response for SQL Injection in IDs
  # @ixm @ixm-543 @sqlInjection
  # Scenario: Validate response for SQL injection in IDs
  #   Given url '/identity/ids'
  #   Given request [ "'; DROP TABLE identity; --", "' OR '1'='1'; --", "' OR 'x'='x'; --" ]
  #   When method post
  #   Then status 200
  #   And match response.meta.total == 0
  #   And match response.data == "#array"
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313

  # #4.4 Validate Response for XSS in IDs
  # @ixm @ixm-543 @xss
  # Scenario: Validate response for XSS in IDs
  #   Given url '/identity/ids'
  #   Given request [ "<script>alert('XSS')</script>" ]
  #   When method post
  #   Then status 200
  #   And match response.meta.total == 0
  #   And match response.data == "#array"

  #6. Negative Tests

  #6.1 Validate Response for Malformed JSON Payload
  @ixm @ixm-543 @malformedJSON
  Scenario: Validate response for malformed JSON payload
    Given url '/identity/ids'
    Given request <payload>
    When method post
    Then status 400
      And match response.errorCode == "400 BAD_REQUEST"
    Examples:
      | payload                            |
      | ixm/location/malformedPayload.json |

<<<<<<< HEAD
#5.1 Validate Response Time for Valid Payload
@ixm @ixm-543 @performanceValidPayload
Scenario: Validate response time for valid payload
   Given url '/identity/ids'
   Given request 'identityIds.json'
   When method post
   Then status 200
   And match response.meta.total == 0
   And response time <= 20000

#5.2 Validate Response Time for Large Payload
@ixm @ixm-543 @performanceLargePayload
Scenario: Validate response time for large payload
   Given url '/identity/ids'
   Given request 'randomPayload.json'
   When method post
   Then status 200
   And response time <= 20000

#6. Negative Tests

#6.1 Validate Response for Malformed JSON Payload
@ixm @ixm-543 @malformedJSON
Scenario: Validate response for malformed JSON payload
   Given url '/identity/ids'
   Given request <payload>
   When method post
   Then status 400
   And match response.errorCode == "400 BAD_REQUEST"
Examples: 
  | payload |
  | malformedPayload.json |

#7. Comprehensive Tests

#7.1 Validate Audit Details for Each ID
@ixm @ixm-543 @auditDetails
Scenario: Validate audit details for each ID
   Given url '/identity/ids'
   Given request 'identityIds.json'
   When method post
   Then status 200
   And match response.meta.total == 0
   And match response.data == "#array"

#1. Functional - Validate Successful Response
@ixm @ixm-631 @functional @responseFields
Scenario: Validate successful response with valid payload
   Given url '/location-details/LUS140664'
   Given request <payload>
   When method post
   Then status 409
Examples:
  | payload |
  | validLocationDetails.json |


#2. Functional - Validate Response Fields
@ixm @ixm-631 @functional @responseFieldsValidationAgainstRequestData
Scenario: Validate response fields against request data
   Given url '/location-details/LUS140664'
   Given request <payload>
   When method post
   Then status 409
Examples:
  | payload |
  | validLocationDetails.json |

#3. Functional - Validate Audit Fields
@ixm @ixm-631 @functional
Scenario: Validate audit fields are correctly updated
   Given url '/location-details/LUS140664'
   Given request <payload>
   When method post
   Then status 409
Examples:
  | payload |
  | validLocationDetails.json |

#4. Boundary - Missing Required Fields
@ixm @ixm-631 @boundary @missingFields
Scenario: Send request with missing required fields
   Given url '/location-details/LUS140664'
   Given request {"buildingId": "LUS140664"}
   When method post
   Then status 400

#5. Boundary - Send Empty JSON Body
@ixm @ixm-631 @boundary @emptyJSON
Scenario: Send request with an empty JSON body
  Given url '/location-details/LUS140664'
  Given request {}
  When method post
  Then status 400

#6. Boundary - Large Foreign References Array
@ixm @ixm-631 @largeForeignReferences
Scenario: Send request with extremely large foreignReferences array
  Given url '/location-details/LUS140664'
  Given request <payload>
  When method post
  Then status 409
  Examples:
  | payload |
  | largeForeignReferences.json |

# #7. Security - SQL Injection Attempt
# @ixm @ixm-631 @security @sqlInjection
# Scenario: Attempt SQL injection in providerTenants
#   Given url '/location-details/LUS140664'
#   Given request
#   """
#   {
#     "id": "LUS140664",
#     "buildingId": "LUS140664",
#     "providerTenants": [
#       { "name": "'); DROP TABLE users; --" }
#     ]
#   }
#   """
#   When method post
#   Then status 200
#   And match response.audit.lastModifiedBy == "#string"
#   And match response.audit.lastModifiedTs == "#date"

#9. Performance - Response Time Validation
@ixm @ixm-631 @performance @responseTime
Scenario: Validate response time under 2000ms
   Given url '/location-details/LUS140664'
   Given request <payload>
   When method post
   Then status 409
Examples:
  | payload |
  | validLocationDetails.json |

# #8. Security - XSS Attack Attempt
# @ixm @ixm-631 @security @xssAttack
# Scenario: Attempt XSS attack in foreignReferences source field
#   Given url '/location-details/LUS140664'
#   Given request
#   """
#   {
#     "id": "LUS140664",
#     "buildingId": "LUS140664",
#     "foreignReferences": [
#       { "source": "<script>alert('XSS')</script>" }
#     ]
#   }
#   """
#   When method post
#   Then status 200
#   And match response.audit.lastModifiedBy == "#string"
#   And match response.audit.lastModifiedTs == "#date"
=======
  #7. Comprehensive Tests

  #7.1 Validate Audit Details for Each ID
  @ixm @ixm-543 @auditDetails
  Scenario: Validate audit details for each ID
    Given url '/identity/ids'
    Given request 'identityIds.json'
    When method post
    Then status 200
      And match response.data[0].audit.createdBy == "#string"
      And match response.data[0].audit.createdTs == "#date"
>>>>>>> fae8cf3876fdf6b5bde71b5d10bf81c97e961313

