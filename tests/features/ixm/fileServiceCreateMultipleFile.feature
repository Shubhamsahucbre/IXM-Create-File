Feature: File Service - Batch Upload Multiple Files
  Batch upload multiple files with their metadata using multipart/form-data.
  
  Endpoint: POST /ixm/file/batch
  Content-Type: multipart/form-data
  Required Parts:
    - metadata: JSON array of file metadata objects
    - files: Binary file data (must correspond to metadata array order)
  
  Required Headers:
    - Authorization: Bearer token
    - x-id-token: Azure AD ID token


  @ixm @file @ixm-file-batch @error
  # Test that API requires binary files - metadata only returns 400
  Scenario: Batch upload multiple OCCUPANCY files without binary data returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"OCCUPANCY","name":"Batch File 1","url":"https://example.com/file1.pdf","buildingId":"LUS140664"},{"fileType":"OCCUPANCY","name":"Batch File 2","url":"https://example.com/file2.pdf","buildingId":"LUS140664"}]}
    When method post
    Then status 400
      And response contains text "file"


  @ixm @file @ixm-file-batch @error
  # Test that API requires binary files for FOREIGN_REFERENCES
  Scenario: Batch upload multiple FOREIGN_REFERENCES files without binary data returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"FOREIGN_REFERENCES","name":"Foreign Ref 1","url":"https://example.com/ref1.json","buildingId":"LUS140664","data":["ref-1","ref-2"]},{"fileType":"FOREIGN_REFERENCES","name":"Foreign Ref 2","url":"https://example.com/ref2.json","buildingId":"LUS140664","data":["ref-3"]}]}
    When method post
    Then status 400
      And response contains text "file"


  @ixm @file @ixm-file-batch @error
  # Test that API requires binary files for mixed types
  Scenario: Batch upload with mixed file types without binary data returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"OCCUPANCY","name":"Mixed Occupancy","url":"https://example.com/occ.pdf","buildingId":"LUS140664"},{"fileType":"FOREIGN_REFERENCES","name":"Mixed Foreign","url":"https://example.com/foreign.json","buildingId":"LUS140664","data":["ref-1"]}]}
    When method post
    Then status 400
      And response contains text "file"


  @ixm @file @ixm-file-batch @error
  # Test that minimal metadata still requires binary files
  Scenario: Batch upload with minimal metadata but no binary files returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"OCCUPANCY","name":"Minimal File","url":"https://example.com/min.pdf","buildingId":"LUS140664"}]}
    When method post
    Then status 400
      And response contains text "file"


  @ixm @file @ixm-file-batch @error
  # Test that single file also requires binary data
  Scenario: Batch upload with single file metadata but no binary returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"OCCUPANCY","name":"Single File","url":"https://example.com/single.pdf","buildingId":"LUS140664","customProperties":{"test":"single"}}]}
    When method post
    Then status 400
      And response contains text "file"


  @ixm @file @ixm-file-batch @error
  # Test validation for empty metadata array
  Scenario: Batch upload with empty metadata array returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[]}
    When method post
    Then status 400


  @ixm @file @ixm-file-batch @error
  # Test validation for missing metadata field (send empty form data)
  Scenario: Batch upload without metadata field returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field test = {}
    When method post
    Then status 400


  @ixm @file @ixm-file-batch @error
  # Test validation for missing fileType
  Scenario: Batch upload with missing fileType in metadata returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"name":"Missing Type","url":"https://example.com/test.pdf","buildingId":"LUS140664"}]}
    When method post
    Then status 400


  @ixm @file @ixm-file-batch @error
  # Test validation for missing name
  Scenario: Batch upload with missing name in metadata returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"OCCUPANCY","url":"https://example.com/test.pdf","buildingId":"LUS140664"}]}
    When method post
    Then status 400


  @ixm @file @ixm-file-batch @error
  # Test validation for missing buildingId
  Scenario: Batch upload with missing buildingId in metadata returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"OCCUPANCY","name":"Missing BuildingId","url":"https://example.com/test.pdf"}]}
    When method post
    Then status 400


  @ixm @file @ixm-file-batch @error
  # Test validation for missing url
  Scenario: Batch upload with missing url in metadata returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"OCCUPANCY","name":"Missing URL","buildingId":"LUS140664"}]}
    When method post
    Then status 400


  @ixm @file @ixm-file-batch @error
  # Test validation for invalid fileType value
  Scenario: Batch upload with invalid fileType value returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"INVALID_TYPE","name":"Invalid Type","url":"https://example.com/test.pdf","buildingId":"LUS140664"}]}
    When method post
    Then status 400


  @ixm @file @ixm-file-batch @error
  # Test validation for invalid buildingId format
  Scenario: Batch upload with invalid buildingId format returns error
    Given headers {"Authorization": "","x-id-token":""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"OCCUPANCY","name":"Invalid BuildingId","url":"https://example.com/test.pdf","buildingId":"INVALID-FORMAT-123"}]}
    When method post
    Then status 400


  @ixm @file @ixm-file-batch @error @security
  # Test that API validates binary files before authentication
  Scenario: Batch upload without authentication returns 400 (checks files first)
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"OCCUPANCY","name":"Unauth File","url":"https://example.com/test.pdf","buildingId":"LUS140664"}]}
    When method post
    Then status 400
      And response contains text "file"


  @ixm @file @ixm-file-batch @error @security
  # Test that API validates binary files before checking x-id-token
  Scenario: Batch upload without x-id-token returns 400 (checks files first)
    Given headers {"Authorization": ""}
    Given url '/file/batch'
    Given form field metadata = {"files":[{"fileType":"OCCUPANCY","name":"Missing Token","url":"https://example.com/test.pdf","buildingId":"LUS140664"}]}
    When method post
    Then status 400
      And response contains text "file"
