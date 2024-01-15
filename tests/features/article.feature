Feature: Article service
All Article related api's exposed from this service.Articles are configured through portal which displays in mobile application.In Articles section, a customer can add, edit and delete the article or can modify it as per the need/requirement.

@article @regression
Scenario: Create Building Articles
  Validate the whether we are able to Create Building Article

  Given url '/article'
  Given form field article
  """"
    {
      "startDate":"2023-11-20T18:09:41.389Z",
      "endDate":"2023-11-22T18:09:41.000Z",
      "title":"Test Article",
      "subTitle":"Test Article",
      "htmlContent":"<p>Test Articles</p>",
      "imageUrl":{
          "imageDownloadUrl":"https://hostcontentrepodev.blob.core.windows.net/articlecontainer/578bb8567b5bed39f735c80043d12837.jpeg"
        },
      "sbsId":"83559b06-7981-4c38-ae49-9a5f68c58ee4",
      "contentUrl":"",
      "customerId":"3310d814-0e32-46ba-90d8-140e3216ba81"
    }
  """
  When method post
  Then status 201
  Given url '/article'
  And path response.id
  Given request {}
  When method get
  Then status 200
  And match response.id == "#notnull"
  And match response.subTitle == "#notnull"
  And match response.title == "#notnull"
  And match response.authorName == "#notnull"
  And match response.startDate == "#notnull"
  And match response.endDate == "#notnull"
  And match response.htmlContent == "#notnull"
  # Delete the article, url and id is taken from previous context
  When method delete
  Then status 200

@article @regression
Scenario: Create Customer Articles
  Validate the whether we are able to Create customer Article

  Given url '/customerArticle'
  Given form field article
  """
    {
      "startDate":"2023-11-27T18:02:40.456Z",
      "endDate":"2023-11-27T18:02:40.456Z",
      "title":"Test Customer Article",
      "subTitle":"sub title for customer article",
      "contentUrl":"https://cbre.com",
      "htmlContent":"<p>Test</p>",
      "imageUrl":{
        "imageDownloadUrl":"https://hostcontentrepodev.blob.core.windows.net/articlecontainer/b195eacea865f4a5504dad5f2f306839.jpeg"
      },
      "customerId":"3310d814-0e32-46ba-90d8-140e3216ba81"
    }
  """
  When method post
  Then status 201
  Given url '/article'
  And path response.id
  Given request {}
  When method get
  Then status 200
  And match response.id == "#notnull"
  And match response.subTitle == "#notnull"
  And match response.title == "#notnull"
  And match response.authorName == "#notnull"
  And match response.startDate == "#notnull"
  And match response.endDate == "#notnull"
  And match response.htmlContent == "#notnull"

  Given url '/customerArticle/#(response.id)#'
  When method delete
  Then status 200

@article @regression
Scenario: Find Article By Id
  We will be checking that we can get the article by id

  Given url '/article'
  Given form field article = {"startDate":"2023-11-20T18:09:41.389Z","endDate":"2023-11-22T18:09:41.000Z","title":"Test Article","subTitle":"Test Article","htmlContent":"<p>Test Articles</p>","imageUrl":{"imageDownloadUrl":"https://hostcontentrepodev.blob.core.windows.net/articlecontainer/578bb8567b5bed39f735c80043d12837.jpeg"},"sbsId":"83559b06-7981-4c38-ae49-9a5f68c58ee4","contentUrl":"","customerId":"3310d814-0e32-46ba-90d8-140e3216ba81"}
  When method post
  Then status 201
  Given url '/article'
  And path response.id
  Given request {}
  When method get
  Then status 200
  And match response.id == "#notnull"
  And match response.subTitle == "#notnull"
  And match response.title == "#notnull"
  And match response.authorName == "#notnull"
  And match response.startDate == "#notnull"
  And match response.endDate == "#notnull"
  And match response.htmlContent == "#notnull"

  Given url '/article/#(response.id)#'
  When method delete
  Then status 200


@article @regression
Scenario: Update Building Article By Id
  We will be updating the article by id

  Given url '/article'
  Given form field article = {"startDate":"2023-11-20T18:09:41.389Z","endDate":"2023-11-22T18:09:41.000Z","title":"Test Article","subTitle":"Test Article","htmlContent":"<p>Test Articles</p>","imageUrl":{"imageDownloadUrl":"https://hostcontentrepodev.blob.core.windows.net/articlecontainer/578bb8567b5bed39f735c80043d12837.jpeg"},"sbsId":"83559b06-7981-4c38-ae49-9a5f68c58ee4","contentUrl":"","customerId":"3310d814-0e32-46ba-90d8-140e3216ba81"}
  When method post
  Then status 201
  Given url '/article'
  And path response.id
  Given request {}
  When method get
  Then status 200
  And match response.id == "#notnull"
  And match response.subTitle == "#notnull"
  Given url '/article'
  And path response.id
  Given form field article = {"startDate":"2023-11-20T18:09:41.389Z","endDate":"2023-11-22T18:09:41.000Z","title":"API Automation Test Article","subTitle":"API Automation Test Article","htmlContent":"<p>Test Articles</p>","imageUrl":{"imageDownloadUrl":"https://hostcontentrepodev.blob.core.windows.net/articlecontainer/578bb8567b5bed39f735c80043d12837.jpeg"},"sbsId":"83559b06-7981-4c38-ae49-9a5f68c58ee4","contentUrl":"","customerId":"3310d814-0e32-46ba-90d8-140e3216ba81"}
  When method put
  Then status 200
  And match response.id == "#notnull"
  And match response.customerId == "#notnull"
  And match response.title == "#notnull"
  And match response.authorName == "#notnull"
  And match response.authorName == "#notnull"
  Given url '/article/#(response.id)#'
  When method delete
  Then status 200

@article @regression
Scenario: Update Customer Article By Id
  We will be updating the article by id

  Given url '/customerArticle'
  Given form field article = {"startDate":"2023-11-27T18:02:40.456Z","endDate":"2023-11-27T18:02:40.456Z","title":"Test Customer Article","subTitle":"sub title for customer article","contentUrl":"https://cbre.com","htmlContent":"<p>Test</p>","imageUrl":{"imageDownloadUrl":"https://hostcontentrepodev.blob.core.windows.net/articlecontainer/b195eacea865f4a5504dad5f2f306839.jpeg"},"customerId":"3310d814-0e32-46ba-90d8-140e3216ba81"}
  When method post
  Then status 201
  Given url '/article'
  And path response.id
  Given request {}
  When method get
  Then status 200
  And match response.id == "#notnull"
  Given url '/customerArticle'
  And path response.id
  Given form field article = {"startDate":"2023-11-27T18:02:40.456Z","endDate":"2023-11-27T18:02:40.456Z","title":"API Automation Test Customer Article","subTitle":"API Automation sub title for customer article","contentUrl":"https://cbre.com","htmlContent":"<p>Test</p>","imageUrl":{"imageDownloadUrl":"https://hostcontentrepodev.blob.core.windows.net/articlecontainer/b195eacea865f4a5504dad5f2f306839.jpeg"},"customerId":"3310d814-0e32-46ba-90d8-140e3216ba81"}
  When method put
  Then status 200
  And match response.id == "#notnull"
  And match response.customerId == "#notnull"
  And match response.title == "#notnull"
  And match response.authorName == "#notnull"
  And match response.authorName == "#notnull"
  Given url '/customerArticle/#(response.id)#'
  When method delete
  Then status 200

@article @regression
Scenario: Find All Article
  We will be checking that we can get all the article

  Given url '/article?queryValue=isPublished%20eq%20true'
  When method get
  Then status 200
  And match response == "#notnull"
  
@article @regression
Scenario: Find All articles By Customer Id
  We will be checking that we can get the article by customer id

  Given url '/article/customer/3310d814-0e32-46ba-90d8-140e3216ba81'
  When method get
  Then status 200
  And match response[0].id == "#notnull"
  And match response[0].customerId == "#notnull"
  And match response[0].isPublished == "#boolean"
  And match response[0].title == "#notnull"
  And match response[0].authorName == "#notnull"
  And match response[0].authorName == "#notnull"
