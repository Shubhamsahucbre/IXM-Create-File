# Host API regression testing suite

SEE LAST TEST RUNS RESULT AT https://solid-adventure-n141n4y.pages.github.io/ .

This is the BDD repo for doing regression testing on Host APIs.

It uses CucumberJS, and a syntax inspired by [Karate](https://github.com/karatelabs/karate).

As a result, users do not have to know about programming to write tests, but you have to know about Cucumber Datatables and docStrings for instance. 

```
    Given url '/space/searchProperties'
    Given request {"propertyKey": "mapSpaceCrossRefId", "propertyValues": ["2100ROSS-17TH-AMBER"]}
    When method post
    Then status 200
    And response.mapSpaceCrossRefId == request.mapSpaceCrossRefId
```

## Installation

- install [VSCode](https://code.visualstudio.com/download).
- install [NodeJS 20 LTS](https://nodejs.org/en). From MacOs, it is recommended to use HomeBrew, and Chocolatey from Windows.
- install Git. From MacOs, it is recommended to use HomeBrew, and Chocolatey from Windows
- from VScode, clone this repository, see [here](https://learn.microsoft.com/en-us/azure/developer/javascript/how-to/with-visual-studio-code/clone-github-repository?tabs=create-repo-command-palette%2Cinitialize-repo-activity-bar%2Ccreate-branch-command-palette%2Ccommit-changes-command-palette%2Cpush-command-palette)
- VSCode will prompt you to open folder, accept
- VSCode will prompt you to install recommended extensions, also accept

## Running

- copy root file `.env.example` an name the copy `.env`
- fill up the variables in `.env` file
- open a terminal in VSCode and run `npm install` to install dependencies, then `npx playwright install chromium` to install a Playwright browser to run authentication

To run tests:
- `npm run testHost "@abc or @xyz"` or `npm run testHost "@abc"`: run Host tests by tag names
- `npm run testIxm "@abc or @xyz"` or `npm run testIxm "@abc"`: run Ixm tests by tag names

- `npm run testDebugHost @toDebug`: run Host tests in debug mode, which provides detailed running steps
- `npm run testDebugIxm @toDebug`: run Ixm tests in debug mode, which provides detailed running steps

After each test run, test reports will be created in the `reports` folder.
  
### Other commands

- `npm run verify`: checks the Typescript and Esling syntax validy of your tests (for developers only)

## Writing tests
This framework uses Cucumber for tests:
- `tests/features` folder contains feature files. The VScode extension will automatically lookup and validate the steps of your scenarios. Sub-folders are authorized.
- `tests/fixtures` folder contains fixture files (JSON static files). Fixtures are a special Cucumber parameter type added in this project. By adding JSON files in this folder, you can call them as json parameters in your tests. Sub-folders are authorized but file name should be unique accross sub-folders.

### Syntax

#### `Given url {string}`

Allows to set a url before querying it. It supports substitution variables, using `#(<keyword>)#` as delimiter. See the (keywords section)[#Reserved keywords].

The url can be either:
- a fully qualified url such as `https://google/com/api/`
- a pathname for Host API, such as `/booking`, the host/environment is set in the .env file

Example: Given url '/space/#(spaceId)#', using a user-defined keyword called "spaceId.

#### `Given request {json}` or `Given request {fixture}` or `Given request`

Allows to set the body of upcoming API call, using respectively:
- an inline JSON, for instance `Given request {"propertyKey": "mapSpaceCrossRefId", "propertyValues": ["2100ROSS-17TH-AMBER"]}`
- a reference to a fixture JSON file, stored in src/fixtures or a subfolder , for instance `Given request myFile.json`
- a docStrings, for instance 
```
Given request 
"""
  {
    "propertyKey": "mapSpaceCrossRefId", 
    "propertyValues": ["2100ROSS-17TH-AMBER"]
  }
"""
```
- a dataTable, for instance 
```
Given request 
  | propertyKey       |   mapSpaceCrossRefId |
  | propertyValues[0] |  2100ROSS-17TH-AMBER |
```

Note that JSON values can reference keywords as values, see the [keywords section](#Reserved keywords).

#### `Given request.{word} = {word}`

Allows to override the request at a specific path:
- first word can be any path, for instance `request.geocoordinates.longitude` or `request.[0].name`
- second word can use a fixed value of reserved keywords as detailed below

#### `Given form field {word} = {json}` or `Given form field {word} = {file}` or `Given form field {word}`

Allows to set the body of upcoming API callin in FormData format, using respectively:
- an inline JSON, for instance `Given form field space = {"propertyKey": "mapSpaceCrossRefId", "propertyValues": ["2100ROSS-17TH-AMBER"]}`
- a reference to a fixture file (supported extensions: json|txt|xlsx|png|jpg), stored in src/fixtures or a subfolder , for instance `Given form field image = myImage.png`
- a docStrings, for instance
```
Given form field property
"""
  {
    "propertyKey": "mapSpaceCrossRefId", 
    "propertyValues": ["2100ROSS-17TH-AMBER"]
  }
"""
```
- a dataTable, for instance
```
Given form field property
  | propertyKey       |   mapSpaceCrossRefId |
  | propertyValues[0] |  2100ROSS-17TH-AMBER |
```

#### `Given path {word}`

Allows to update url by concatenating a path to url. Useful for instance if previous query retrieved a list and you want to query the nth item in the list.

Example: Given path response[0].id

#### `Given headers {json}`

Allows to set the headers. We only support inline JSON, as most headers are set automatically for Host.

A value for a header can come from environment variable, simply by using a string with `process.env.<env_variable_name>`

Example: Given headers {"Authorization":"process.env.PLANON_AUTH"}

#### `Given def {word} = {}`

Allows to define a custom variable for later use as substitution variable.

Example: Given def space = response[0]

#### `Given call feature {word}.feature`

Allows to re-use features in a scenario, for instance cleanup of backend database, or often used sequence.

Example: Given call feature cleanup.feature


#### `Given url {string} with query parameters {json}`

Allows setting a URL with dynamic query parameters. The first parameter is the base URL, and the second parameter is a JSON object containing key-value pairs for query parameters.

The query parameters support:
- Static values (string, number, boolean)
- Dynamic values using `$` prefix to reference variables from context

Example with Static Query Parameters:
```gherkin
Given url '/location-details' with query parameters {"buildingId": "LUS140664", "skip": 0, "limit": 10}
```
This will construct: `/location-details?buildingId=LUS140664&skip=0&limit=10`

Example with Dynamic Query Parameters:
```gherkin
Given def bldgId = "LUS140664"
Given url '/location-details' with query parameters {"buildingId": "$bldgId", "skip": 0}
```
This will resolve `$bldgId` from context and construct: `/location-details?buildingId=LUS140664&skip=0`

Notes:
- Base URL is required
- Query parameters must be string, number, or boolean
- Dynamic values must be prefixed with `$` and exist in context
- URL encoding is automatically handled
- Multiple parameters are joined with `&`
- If base URL already has query parameters (contains `?`), additional parameters are appended with `&`

Error Handling:
- Throws an error if the base URL is not provided.
- Throws an error if a dynamic value is undefined or not found in the context.
- Throws an error if a query parameter has an invalid type (not string, number, or boolean).


#### `When wait for {int} seconds`

Wait for X seconds, may be useful when API triggers async processes in background, for instance:
- when we update sensor values, it may take a couple of seconds from API acknowledgement to Eventbus and Redis update (async process)
- when we update a booking event, it may also take some time to get desk/room booking status, as rules are processed asynchronuously by backend

#### `When method {word}`

Triggers the API call, must be one of get/put/post/delete.

For `delete` method, if the path does not end with a uuid, it will look at the previous response and find an 'id' property, whether the response is an object or array of object, and concatenate the id to the current url.

Example: When method get

`Then status {int}`

Check on status.

Example: Then status 200

#### `Then match {} == {json}` or `Then match {} == {fixture}` or `Then match {} == {string}` or `Then match {} ==`

Matchers to compare result of API call to static or dynamic values. Note that the comparison is not a deep equal -we only match the properties present in the right hand side of the matcher-.

The options for calling are using:
- an inline JSON, for instance `Then match response[0] == {"propertyKey": "#notnull", "propertyValues": ["2100ROSS-17TH-AMBER"]}`
- a reference to a fixture JSON file, stored in src/fixtures or a subfolder , for instance `Then match response == myFile.json`
- a fixed value or substitution value, for instance: `Then match response.startTime == request.startTime`
- a docStrings, for instance 
```
Then match response.location ==
"""
  {
    "propertyKey": "mapSpaceCrossRefId", 
    "propertyValues": ["2100ROSS-17TH-AMBER"]
  }
"""
```
- a dataTable, for instance 
```
Then match response.location ==
  | propertyKey       |   mapSpaceCrossRefId |
  | propertyValues[0] |  2100ROSS-17TH-AMBER |
```

For both sides of the matcher, we can use reserved keywords. 

For right hand side of matcher,we also have a few matching rules that can replace actual values
- "#notnull": property key is present and a value is set
- "#null": property key is present and the value is null
- "#date": property key is present and the value is an ISO 8601 date string 
- "#string": property key is present and the value is a string 
- "#boolean": property key is present and the value is a boolean  
- "#array": property key is present and the value is an array  
- "#number": property key is present and the value is a number  
- "#uuid": property key is present and the value is a uuid  
- "#ignore": ignore this property for comparison  
- "#regexp /<myregex>/": property matches the provided regexp

#### `Then match {} (!=|>|<|>=|<=) {json}` or `Then match {} (!=|>|<|>=|<=) {fixture}` or `Then match {} (!=|>|<|>=|<=) {string}` or `Then match {} (!=|>|<|>=|<=)`

Matchers to compare the result of an API call to static or dynamic values using the following comparison operators: (`!=`, `>`, `<`, `>=`, `<=`). Note that the comparison is not a deep equal - it only matches the properties present on the right-hand side of the matcher.

The options for calling are:
- a fixed value or substitution value, for instance: `Then match response.meta.total > 100`

### Examples of Usage
- **Checking for Not Equal**: `Then match response.meta.total != 50`
- **Checking for Greater Than**: `Then match response.meta.limit > 5`
- **Checking for Less Than**: `Then match response.meta.limit < 200`
- **Checking for Greater Than or Equal To**: `Then match response.meta.skip >= 0`
- **Checking for Less Than or Equal To**: `Then match response.meta.limit <= 300`

These examples demonstrate how to use each of the comparison operators (`!=`, `>`, `<`, `>=`, `<=`) to validate specific fields in the response against a given value.

### Reserved keywords

| Keyword                   | Description   |
| ------------------------- | ------------- |
| request                   | Content of the body request of latest API call, set using `Given request...`. Supports selectors, such as `request.id`.  |
| response                  | Content of the body response of latest API call, set by `When method...`. Supports selectors, such as `response[0].id`.  |
| date                      | A date helper object, see [detailed section](#Date helper)
| random(<optional prefix>) | A random string generator function, with an optional prefix as parameter
| <your_keyword>            | You can add your own keywords using `Given def <keyword> = ...`, for instance `Given def space = response[0]`. Supports selectors, such as `space.id`.


### Date helper

The date helper object provides several functions.

#### `now(options)`

Returns the current datetime, in ISO string format, rounded to closest previous quarter.

Example: date.now() returns 2023-07-20T12:30:00.000Z

__options__ 
An optional object with the following optional properties:
- dateOnly: whether we should return just the date part of the string, for instance `2023-12-25`
- decimals: the number of milliseconds decimals in date, default to 3 (ISO)

#### `addMinutes(numberOfMinutes)`

Returns the current time, augmented by the number of minutes, rounded to closest next quarter.

Example: date.addMinutes(15) returns 2023-07-20T12:45:00.000Z

#### `addHours(numberOfHours)`

Returns the current time, augmented by the number of hours, rounded to closest next quarter.

Example: date.addHours(25) returns 2023-07-20T14:30:00.000Z

#### `endOfDay(date)`

Returns the end of the day in ISO string format for the date provided (also in ISO string format). If no date is provided as parameter, it uses current day in system timezone.

#### `startOfDay(offsetHours = 0, date?: string)`

Returns the start of the day in ISO string format for the date provided (also in ISO string format). If no date is provided as parameter, it uses current day in system timezone.

Offset parameter can be used to start after x hours.

### Re-usability

There are several options for DRY:
1- inside a feature file, one may use the Gherkin `Background` keyword to run a sequence of action before each scenario in the file
2- to re-use the same action sequence accross different feature files, use the action `Given call feature {word}.feature`. This action interact with the current scenario's state, so it gets for instance the url set previously in current scenario, and may set for instance a new value for response.

### Future
- [ ] Add scheduled / onDemand runner in GH action
- [ ] add google authentication and choose provider (https://github.com/googleapis/google-auth-library-nodejs/issues/916) and https://developers.google.com/identity/protocols/oauth2/service-account#delegate-domain-wide-authority
- [ ] support for EMS / RS: pending multi resource providers support in Host, due with Planon deliverable
