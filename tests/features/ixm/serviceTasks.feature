Feature: Validate IXM Service Tasks related APIs

  # ************************* CRUD Operations for Checklist Category *************************

  @createChecklistCategory @updateChecklistCategory @deleteChecklistCategory @crud-checklist-category
  Scenario: Complete CRUD operations for checklist category

    # Step 1: CREATE - Create a new checklist category
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category'
    Given request with variables
      """
      {
        "name": "<categoryName>"
      }
      """
    When method post
    Then status 200
      And match response.id == "#string"
      And match response.name == "<categoryName>"
      And match response.audit.createdBy == "#string"
      And match response.audit.createdTs == "#date"
      And match response.audit.lastModifiedBy == "#string"
      And match response.audit.lastModifiedTs == "#date"
      And capture def categoryId = response.id

    # Step 2: READ - Fetch the created category by ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/{categoryId}' with path parameters {"categoryId": "$categoryId"}
    When method GET
    Then status 200
      And match response.id == "$categoryId"
      And match response.name == "<categoryName>"
      And match response.audit.createdBy == "#string"
      And match response.audit.createdTs == "#date"
      And match response.audit.lastModifiedBy == "#string"
      And match response.audit.lastModifiedTs == "#date"

    # Step 3: UPDATE - Update the category
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/{categoryId}' with path parameters {"categoryId": "$categoryId"}
    Given request with variables
      """
      {
        "name": "<categoryNameUpdated>"
      }
      """
    When method put
    Then status 200
      And match response.id == "$categoryId"
      And match response.name == "<categoryNameUpdated>"
      And match response.audit.lastModifiedBy == "#string"
      And match response.audit.lastModifiedTs == "#date"

    # Step 4: VERIFY UPDATE - Fetch again to confirm changes
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/{categoryId}' with path parameters {"categoryId": "$categoryId"}
    When method GET
    Then status 200
      And match response.name == "<categoryNameUpdated>"

    # Step 5: DELETE - Remove the category
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/{categoryId}' with path parameters {"categoryId": "$categoryId"}
    When method delete
    Then status 200

    # Step 6: VERIFY DELETE - Confirm category no longer exists
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/{categoryId}' with path parameters {"categoryId": "$categoryId"}
    When method delete
    Then status 404
      And response contains text "Checklist Category not found"

    # Step 7: VERIFY fetch - Fetch again to confirm changes
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/{categoryId}' with path parameters {"categoryId": "$categoryId"}
    When method GET
    Then status 500
      And response contains text "No record exists with id"

    Examples:
      | categoryName           | categoryNameUpdated              |
      | Wellness room/Sick bay | Wellness room/Sick bay - Updated |
  # | Equipment Maintenance  | Equipment Maintenance - Updated  |

  @getChecklistCategory @list-all
  Scenario: Get all checklist categories with pagination
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category' with query parameters {"skip": "<skip>", "limit": "<limit>"}
    When method GET
    Then status 200
      And match response.meta.total == "#number"
      And match response.meta.skip == <skip>
      And match response.meta.limit == <limit>
    Then match response.data.length >= 0
      And match response.data is array
      And match response.data[0].id == "#string"
      And match response.data[0].name == "#string"
      And match response.data[0].audit.createdBy == "#string"
      And match response.data[0].audit.createdTs == "#date"
      And match response.data[0].audit.lastModifiedBy == "#string"
      And match response.data[0].audit.lastModifiedTs == "#date"

    Examples:
      | skip | limit |
      | 0    | 10    |
      | 0    | 25    |
      | 10   | 10    |

  # ************************* Negative Test Scenarios *************************

  @negative @createChecklistCategory @empty-name
  Scenario: Create checklist category with empty name
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category'
    Given request {"name":}
    When method post
    Then status 500
      And response contains text "BAD_REQUEST"

  @negative @createChecklistCategory @duplicate-name
  Scenario: Create checklist category with duplicate name
    # Create first category
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category'
    Given request {"name": "Unique Category Name"}
    When method post
    Then status 201
      And capture def categoryId1 = response.id

    # Try to create duplicate
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category'
    Given request {"name": "Unique Category Name"}
    When method post
    Then status 409
      And response contains text "already exists"

    # Cleanup
    Given url '/task/checklist/category/{categoryId1}' with path parameters {"categoryId1": "$categoryId1"}
    When method delete
    Then status 201

  @negative @getChecklistCategory @invalid-category-id
  Scenario: Get checklist category with non-existent ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/non-existent-id-12345'
    When method GET
    Then status 500
      And response contains text "No record exists with id"

  @negative @updateChecklistCategory @invalid-category-id_name
  Scenario: Update non-existent checklist category
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/non-existent-id-12345'
    Given request {"name": "Updated Name"}
    When method put
    Then status 500
      And response contains text "Failed to update category with id"

  @negative @deleteChecklistCategory @del_invalid-category-id
  Scenario: Delete non-existent checklist category
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/non-existent-id-12345'
    When method delete
    Then status 404
      And response contains text "not found"

  @negative @deleteChecklistCategory @double-delete
  Scenario: Delete checklist category twice
    # Create category
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category'
    Given request {"name": "Category to Delete Twice"}
    When method post
    Then status 201
      And capture def categoryId = response.id

    # First delete
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/{categoryId}' with path parameters {"categoryId": "$categoryId"}
    When method delete
    Then status 200

    # Second delete should fail
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/{categoryId}' with path parameters {"categoryId": "$categoryId"}
    When method delete
    Then status 404

  @negative @createChecklistCategory @invalid-data-types
  Scenario Outline: Create checklist category with invalid data types
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category'
    Given request with variables
      """
      <request_body>
      """
    When method post
    Then status 500
      And response contains text "<error_message>"

    Examples:
      | request_body   | error_message                                        |
      | {"name": 123}  | name must be string                                  |
      | {"name": null} | Error occurred while creating the checklist category |

  @negative @getChecklistCategory @invalid-pagination
  Scenario Outline: Get checklist categories with invalid pagination parameters
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category' with query parameters {"skip": "<skip>", "limit": "<limit>"}
    When method GET
    Then status 400
      And response contains text "<error_message>"

    Examples:
      | skip | limit | error_message                |
      | -1   | 10    | skip must be non-negative    |
      | 0    | 0     | limit must be greater than 0 |
      | 0    | 1001  | limit must be less than 1000 |
      | abc  | 10    | skip must be a number        |

  # ************************* CRUD Operations for Checklist Template *************************

  @createChecklistTemplate @updateChecklistTemplate @deleteChecklistTemplate @crud-checklist-template
  Scenario: Complete CRUD operations for checklist template

    # Step 0: CREATE CATEGORY - Create a category first (prerequisite)
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category'
    Given request with variables
      """
      {
        "name": "<categoryName>"
      }
      """
    When method post
    Then status 200
      And capture def categoryId = response.id

    # Step 1: CREATE - Create a new checklist template
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template'
    Given request with variables
      """
      {
        "status": "DRAFT",
        "templateName": "<templateName>",
        "category": "<categoryName>",
        "globalChecklist": false,
        "description": "<templateDescription>",
        "checkListItems": [
          "Pool cleaning",
          "Lounging area setup",
          "Garden maintenance",
          "BBQ area preparation",
          "Outdoor lighting check",
          "Safety equipment inspection",
          "Bar area setup"
        ],
        "locationId": "<buildingId>"
      }
      """
    When method post
    Then status 200
      And match response.id == "#string"
      And match response.templateName == "<templateName>"
      And match response.description == "<templateDescription>"
      And match response.category == "<categoryName>"
      And match response.globalChecklist == "#boolean"
      And match response.checkListItemsCount == "#number"
      And match response.locationId == "<buildingId>"
      And match response.audit.createdBy == "#string"
      And match response.audit.createdTs == "#date"
      And match response.audit.lastModifiedBy == "#string"
      And match response.audit.lastModifiedTs == "#date"
      And capture def templateId = response.id

    # Step 2: READ - Fetch the created template by ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/{templateId}' with path parameters {"templateId": "$templateId"}
    When method GET
    Then status 200
      And match response.id == "$templateId"
      And match response.templateName == "<templateName>"
      And match response.description == "<templateDescription>"
      And match response.category == "<categoryName>"
      And match response.globalChecklist == "#boolean"
      And match response.checkListItemsCount == "#number"
      And match response.audit.createdBy == "#string"
      And match response.audit.createdTs == "#date"
      And match response.audit.lastModifiedBy == "#string"
      And match response.audit.lastModifiedTs == "#date"

    # Step 3: UPDATE - Update the template
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/{templateId}' with path parameters {"templateId": "$templateId"}
    Given request with variables
      """
      {
        "status": "ACTIVE",
        "templateName": "<templateNameUpdated>",
        "category": "<categoryName>",
        "globalChecklist": false,
        "description": "<templateDescriptionUpdated>",
        "checkListItems": [
          "Pool cleaning - done",
          "Lounging area setup",
          "Garden maintenance",
          "BBQ area preparation",
          "Outdoor lighting check",
          "Safety equipment inspection",
          "Bar area setup"
        ],
        "locationId": "<buildingId>"
      }
      """
    When method put
    Then status 200
      And match response.id == "$templateId"
      And match response.templateName == "<templateNameUpdated>"
      And match response.description == "<templateDescriptionUpdated>"
      And match response.globalChecklist == "#boolean"
      And match response.checkListItemsCount == "#number"
      And match response.locationId == "<buildingId>"
      And match response.audit.lastModifiedBy == "#string"
      And match response.audit.lastModifiedTs == "#date"

    # Step 4: VERIFY UPDATE - Fetch again to confirm changes
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/{templateId}' with path parameters {"templateId": "$templateId"}
    When method GET
    Then status 200
      And match response.templateName == "<templateNameUpdated>"
      And match response.description == "<templateDescriptionUpdated>"
      And match response.globalChecklist == "#boolean"
      And match response.checkListItemsCount == "#number"
      And match response.locationId == "<buildingId>"
      And match response.category == "<categoryName>"

    # Step 5: DELETE - Remove the template
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/{templateId}' with path parameters {"templateId": "$templateId"}
    When method delete
    Then status 204

    # Step 6: VERIFY DELETE - Confirm template no longer exists
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/{templateId}' with path parameters {"templateId": "$templateId"}
    When method GET
    Then status 404
      And response contains text "Checklist Template not found with id"

    # Step 7: DELETE - Again Remove the template
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/{templateId}' with path parameters {"templateId": "$templateId"}
    When method delete
    Then status 404
      And response contains text "Checklist Template not found with id"

    # Step 8: CLEANUP - Delete the category
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category/{categoryId}' with path parameters {"categoryId": "$categoryId"}
    When method delete
    Then status 200

    Examples:
      | categoryName | templateName                | templateDescription                 | templateNameUpdated                 | templateDescriptionUpdated                    | buildingId |
      #| Safety Inspections | Monthly Safety Checklist    | Monthly safety inspection template  | Monthly Safety Checklist Updated    | Monthly safety inspection template - Updated  | LUK100002  |
      | Banquet Hall | Event Preparation Checklist | Sangeet event preparation checklist | Event Preparation Checklist Updated | Sangeet event preparation checklist - Updated | LUK100002  |

  @getChecklistTemplate @list-all-templates
  Scenario: Get all checklist templates with pagination
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template' with query parameters {"skip": "<skip>", "limit": "<limit>"}
    When method GET
    Then status 200
      And match response.meta.total == "#number"
      And match response.meta.skip == <skip>
      And match response.meta.limit == <limit>
      And match response.data is array
      And match response.data[0].id == "#string"
      And match response.data[0].templateName == "#string"
      And match response.data[0].category == "#string"
      And match response.data[0].globalChecklist == "#boolean"
      #And match response.data[0].description == "#string"
      And match response.data[0].checkListItemsCount == "#number"
      #And match response.data[0].locationId == "#string"
      And match response.data[0].audit.createdBy == "#string"
      And match response.data[0].audit.createdTs == "#date"
      And match response.data[0].audit.lastModifiedBy == "#string"
      And match response.data[0].audit.lastModifiedTs == "#date"

    Examples:
      | skip | limit |
      | 0    | 10    |
      | 0    | 25    |
      | 4    | 10    |

  # ************************* Negative Test Scenarios for Checklist Template *************************

  @negative @createChecklistTemplate @missing-template_required-fields
  Scenario Outline: Create checklist template with missing required fields
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template'
    Given request with variables
      """
      <request_body>
      """
    When method post
    Then status 400
      And response contains text "<error_message>"

    Examples:
      | request_body                                                                                                                                                                                                                                     | error_message                                        |
      | { "status": "ACTIVE", "templateName": "", "category": "Outdoor Space/ Balcony/ Patio", "globalChecklist": false, "description": "Sangeet event preparation checklist", "locationId": "LUK100002", "checkListItems": [] }                         | Template Name is required and must not be empty      |
      | { "status": "ACTIVE", "templateName": "Event preparation", "category": "", "globalChecklist": false, "description": "Sangeet event preparation checklist", "locationId": "LUK100002", "checkListItems": [ "Pool cleaning"] }                     | Category is required and must not be empty           |
      | { "status": "ACTIVE", "templateName": "Event preparation", "category": "Outdoor Space/ Balcony/ Patio", "globalChecklist": false, "description": "Sangeet event preparation checklist", "locationId": "", "checkListItems": [ "Pool cleaning"] } | locationId is required when globalChecklist is false |

  @negative @createChecklistTemplate @template_invalid-category-id
  Scenario: Create checklist template with non-existent category ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template'
    Given request with variables
      """
      {
        "status": "ACTIVE",
        "templateName": "Event preparation",
        "category": "Outdoor",
        "globalChecklist": false,
        "description": "Sangeet event preparation checklist",
        "locationId": "LUK100002",
        "checkListItems": [
          "Pool cleaning",
          "Lounging area setup",
          "Garden maintenance",
          "BBQ area preparation",
          "Outdoor lighting check",
          "Safety equipment inspection",
          "Bar area setup"
        ]
      }
      """
    When method post
    Then status 400
      And response contains text "Category with name 'Outdoor' is not exists"

  @negative @createChecklistTemplate @duplicate-template-name
  Scenario: Create checklist template with duplicate name in same category
    # Create category
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/category'
    Given request {"name": "Duplicate Test Category"}
    When method post
    Then status 200
      And capture def categoryId = response.id

    # Create first template
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template'
    Given request with variables
      """
      {
        "status": "ACTIVE",
        "templateName": "Event preparation",
        "category": "$categoryId",
        "globalChecklist": false,
        "description": "Sangeet event preparation checklist",
        "locationId": "LUK100002",
        "checkListItems": [
          "Pool cleaning",
          "Lounging area setup"
        ]
      }
      """
    When method post
    Then status 200
      And capture def templateId1 = response.id

    # Try to create duplicate
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template'
    Given request with variables
      """
      {
        "status": "ACTIVE",
        "templateName": "Event preparation",
        "category": "$categoryId",
        "globalChecklist": false,
        "description": "Sangeet event preparation checklist",
        "locationId": "LUK100002",
        "checkListItems": [
          "Pool cleaning",
          "Lounging area setup"
        ]
      }
      """
    When method post
    Then status 200
      And capture def templateId2 = response.id

    # Cleanup
    Given url '/task/checklist/template/{templateId1}' with path parameters {"templateId1": "$templateId1"}
    When method delete
    Then status 204
    Given url '/task/checklist/template/{templateId2}' with path parameters {"templateId2": "$templateId2"}
    When method delete
    Then status 204
    Given url '/task/checklist/category/{categoryId}' with path parameters {"categoryId": "$categoryId"}
    When method delete
    Then status 200

  @negative @getChecklistTemplate @invalid-template-id
  Scenario: Get checklist template with non-existent ID
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/non-existent-template-id-12345'
    When method GET
    Then status 404
      And response contains text "Checklist Template not found with id"

  @negative @updateChecklistTemplate @invalid-template-id
  Scenario: Update non-existent checklist template
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/non-existent-template-id-12345'
    Given request with variables
      """
      {
        "status": "ACTIVE",
        "templateName": "Event preparation",
        "category": "Outdoor Space/ Balcony/ Patio",
        "globalChecklist": false,
        "description": "Sangeet event preparation checklist",
        "locationId": "LUK100002",
        "checkListItems": [
          "Pool cleaning",
          "Lounging area setup"
        ]
      }
      """
    When method put
    Then status 404
      And response contains text "Checklist Template not found with id"

  @negative @deleteChecklistTemplate @invalid-template-id
  Scenario: Delete non-existent checklist template
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/non-existent-template-id-12345'
    When method delete
    Then status 404
      And response contains text "Checklist Template not found with id"

  @negative @getChecklistTemplate @invalid-pagination
  Scenario Outline: Get checklist templates with invalid pagination parameters
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template' with query parameters {"skip": "<skip>", "limit": "<limit>"}
    When method GET
    Then status 400
      And response contains text "<error_message>"

    Examples:
      | skip | limit | error_message                |
      | -1   | 10    | skip must be non-negative    |
      | 0    | 0     | limit must be greater than 0 |
      | 0    | 1001  | limit must be less than 1000 |
      | abc  | 10    | skip must be a number        |
      | 10   | xyz   | limit must be a number       |

  # ************************* CRUD Operations for Checklist Items *************************

  @createChecklistItems @updateChecklistItems @deleteChecklistItems @crud-checklist-items
  Scenario: Complete CRUD operations for checklist template checkListItems
    # Step 1: CREATE - Create a new checklist template with checkListItems
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template'
    Given request with variables
      """
      {
        "status": "DRAFT",
        "templateName": "<templateName>",
        "category": "<categoryName>",
        "globalChecklist": false,
        "description": "<templateDescription>",
        "checkListItems": [],
        "locationId": "<buildingId>"
      }
      """
    When method post
    Then status 200
      And capture def templateId = response.id

    # Step 2: CREATE - add checklist items
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/{templateId}/addChecklistItem' with path parameters {"templateId": "$templateId"}
    Given request with variables
      """
      {
        "checklistItemName": "<item>"
      }
      """
    When method post
    Then status 200

    # Step 2: UPDATE - update checklist items
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/{templateId}/updateChecklistItem' with path parameters {"templateId": "$templateId"}
    Given request with variables
      """
      {
        "existingChecklistItemName": "<item>",
        "currentChecklistItemName": "<updatedItemName>"
      }
      """
    When method put
    Then status 200

    # Step 3: DELETE - Delete checklist items
    Given headers {"Authorization": "", "x-id-token": ""}
    Given url '/task/checklist/template/{templateId}/deleteChecklistItem' with both path parameters and query parameters {"templateId": "$templateId"} {"checklistItemName": "<updatedItemName>"}
    When method delete
    Then status 204

    Examples:
      | categoryName                  | templateName                | templateDescription                 | buildingId | item          | updatedItemName |
      | Outdoor Space/ Balcony/ Patio | Event Preparation Checklist | Sangeet event preparation checklist | LUK100002  | Pool cleaning | Hard rock setup |