# Salary Deviations

A salary deviation ("löneavvikelse") is a registration of hours or a quantity on a salary type, e.g. overtime saved as compensatory time or compensatory leave.

A salary deviation can't be changed or deleted when it

* is attested (`status` 3) or salary processed (`isSalaryProcessed`)
* was created from the time code of a time log. It can only be changed through the time log in Seven Time
* is on a day in a locked period, or on a day the user's time is marked as done. This follows the user in `createdByUser`, `modifiedByUser` or `deletedByUser`, as when that user makes the change in Seven Time. It also applies when a salary deviation is created

The user and the day can't be changed while the salary deviation is waiting for attest (`status` 10).

These requests return HTTP 400.

## Get Salary Deviations

```shell
curl "https://app.seventime.se/api/2/salaryDeviations/?user=5f48eb3ea1b2c3d4e5002002&fromDate=2026-11-01&toDate=2026-11-30&limit=100&page=1" \
  -H "Client-Secret: thisismysecretkey" \
  -H "Content-type: application/json"
```

```javascript
/* Sample with the request library */

let url = "https://app.seventime.se/api/2/salaryDeviations/?user=5f48eb3ea1b2c3d4e5002002&fromDate=2026-11-01&toDate=2026-11-30&limit=100&page=1";
let options = {
  url: url,
  headers: {
    "Client-Secret": "thisismysecretkey",
    "Content-Type": "application/json",
    "Accept": 'application/json'
  }
};

request(options, function(error, response, body) {
  if (!error && response.statusCode == 200) {
    let info = JSON.parse(body);
    // ...
  } else {
    console.error("Error when calling API! HTTP Code: " + response.statusCode + ", Error message: " + body.errorMessage);
  }
});
```

> The above command returns JSON structured like this:

```json
{
  "meta": {
    "totalResources": 1,
    "totalResourcesIsExact": true,
    "totalPages": 1,
    "currentPage": 1,
    "hasMore": false,
    "nextPage": null
  },
  "data": [
    {
      "_id": "6b11f0c2a1b2c3d4e5002001",
      "timestamp": "2026-11-10T11:00:00.000Z",
      "user": "5f48eb3ea1b2c3d4e5002002",
      "userName": "Anna Andersson",
      "salaryType": "574ed842a1b2c3d4e5002003",
      "salaryTypeName": "Extratid - Komptid",
      "salaryTypeCode": "310",
      "unitType": "1",
      "time": 1.5,
      "description": "",
      "status": 1,
      "attestedBy": null,
      "isSalaryProcessed": false,
      "salaryCompilation": null,
      "createdAt": "2026-11-10T15:20:11.482Z",
      "updatedAt": "2026-11-10T15:20:11.482Z"
    }
  ]
}
```

This endpoint retrieves salary deviations. At least one filter is required, otherwise HTTP 422 is returned.

### HTTP Request

`GET https://app.seventime.se/api/2/salaryDeviations`

### Query Parameters

Parameter | Default | Description
--------- | ------- | -----------
user              |  | If specified, salary deviations for the user with this id will be included.
salaryType        |  | If specified, salary deviations with the salary type with this id will be included. See [Get User Salary types](#get-user-salary-types)
isSalaryProcessed |  | `true` or `false`. If specified, only salary deviations that are, or are not, salary processed will be included.
status            |  | If specified, salary deviations with this status will be included. 1 = New, 3 = Attested, 10 = Waiting for attest
fromDate          |  | If specified, salary deviations on or after this date will be included. The date has to be in the format 'YYYY-MM-DD'
toDate            |  | If specified, salary deviations on or before this date will be included. The date has to be in the format 'YYYY-MM-DD'
lastModified      |  | If specified, salary deviations that have been modified since the specified timestamp will be included (compared with `updatedAt`). Accepted formats: 'YYYY-MM-DD', 'YYYY-MM-DD HH:MM', 'YYYY-MM-DD HH:MM:SS', 'YYYY-MM-DDTHH:MM', 'YYYY-MM-DDTHH:MM:SS'. An invalid value returns HTTP 400. Deleted salary deviations are not included
cursor            |  | `first` to page with a cursor instead of `page`, then `meta.nextCursor` from the previous response. Can't be combined with `page`, `sortBy` or `sortDirection`. See [Paging with a cursor](#paging-with-a-cursor)
sortBy            | timestamp | If specified, a sort will be made on the specified parameter
sortDirection     |  | "ascending" or "descending". The sort order will be ascending or descending
limit             | 100 | Number of salary deviations per page. Maximum 500
page              | 1 | Page number

### Response fields

Field | Description
--------- | -----------
timestamp | The day of the salary deviation (at 12:00 Swedish time)
time      | Hours, or the quantity when `unitType` is "2"
unitType  | The unit of the salary type. "1" = Hours, "2" = Quantity
status    | 1 = New, 3 = Attested, 10 = Waiting for attest

## Get a specific Salary Deviation

```shell
curl "https://app.seventime.se/api/2/salaryDeviations/6b11f0c2a1b2c3d4e5002001" \
  -H "Client-Secret: thisismysecretkey" \
  -H "Content-type: application/json"
```

```javascript
/* Sample with the request library */

let url = "https://app.seventime.se/api/2/salaryDeviations/6b11f0c2a1b2c3d4e5002001";
let options = {
  url: url,
  headers: {
    "Client-Secret": "thisismysecretkey",
    "Content-Type": "application/json",
    "Accept": 'application/json'
  }
};

request(options, function(error, response, body) {
  if (!error && response.statusCode == 200) {
    let info = JSON.parse(body);
    // ...
  } else {
    console.error("Error when calling API! HTTP Code: " + response.statusCode + ", Error message: " + body.errorMessage);
  }
});
```

> The above command returns JSON structured like this:

```json
{
  "data": {
    "_id": "6b11f0c2a1b2c3d4e5002001",
    "timestamp": "2026-11-10T11:00:00.000Z",
    "user": "5f48eb3ea1b2c3d4e5002002",
    "userName": "Anna Andersson",
    "salaryType": "574ed842a1b2c3d4e5002003",
    "salaryTypeName": "Extratid - Komptid",
    "salaryTypeCode": "310",
    "unitType": "1",
    "time": 1.5,
    "description": "",
    "status": 1,
    "attestedBy": null,
    "isSalaryProcessed": false,
    "salaryCompilation": null,
    "createdAt": "2026-11-10T15:20:11.482Z",
    "updatedAt": "2026-11-10T15:20:11.482Z"
  }
}
```

This endpoint retrieves a specific salary deviation.

### HTTP Request

`GET https://app.seventime.se/api/2/salaryDeviations/<ID>`

### URL Parameters

Parameter | Description
--------- | -----------
ID | The ID of the salary deviation to retrieve

## Create a Salary Deviation

```shell
curl -X POST "https://app.seventime.se/api/2/salaryDeviations/" \
  -H "Client-Secret: thisismysecretkey" \
  -H "Content-Type: application/json" \
  -d '{"createdByUser":"51203146a1b2c3d4e5002004","user":"5f48eb3ea1b2c3d4e5002002","salaryType":"574ed842a1b2c3d4e5002003","timestamp":"2026-11-10","time":1.5}'
```

```javascript
let jsonData = {
  createdByUser: '51203146a1b2c3d4e5002004',
  user: '5f48eb3ea1b2c3d4e5002002',
  salaryType: '574ed842a1b2c3d4e5002003',
  timestamp: '2026-11-10',
  time: 1.5
};

let options = {
  url: 'https://app.seventime.se/api/2/salaryDeviations',
  json: jsonData,
  headers: {
    "Client-Secret": "thisismysecretkey",
    "Content-Type": "application/json",
    "Accept": 'application/json'
  }
};

request.post(options, function (error, response, body) {
  if (!error && response.statusCode === 200) {
    console.log("Salary deviation created: _id: " + body._id);
  } else {
    console.error("ERROR! Unable to create salary deviation: " + error);
    console.error(body);
  }
});
```

> The above command returns JSON structured like this:

```json
{
  "_id": "6b11f0c2a1b2c3d4e5002001",
  "timestamp": "2026-11-10T11:00:00.000Z",
  "user": "5f48eb3ea1b2c3d4e5002002",
  "userName": "Anna Andersson",
  "salaryType": "574ed842a1b2c3d4e5002003",
  "salaryTypeName": "Extratid - Komptid",
  "salaryTypeCode": "310",
  "unitType": "1",
  "time": 1.5,
  "description": "",
  "status": 1,
  "attestedBy": null,
  "isSalaryProcessed": false,
  "salaryCompilation": null,
  "createdAt": "2026-11-10T15:20:11.482Z",
  "updatedAt": "2026-11-10T15:20:11.482Z"
}
```

This endpoint creates a salary deviation.

### HTTP Request

`POST https://app.seventime.se/api/2/salaryDeviations/`

### POST Parameters

Parameter | Type | Required? | Description
--------- | ----------- | ----------- | -----------
createdByUser | String | Yes | Id of the user who creates the salary deviation
user          | String | Yes | Id of the user on the salary deviation
salaryType    | String | Yes | Id of the salary type. It must be possible to register as a deviation (`canBeRegistered`) and not be an absence or rule type (`isAbsenceTimeType`, `isRuleType`), see [Get User Salary types](#get-user-salary-types)
timestamp     | String | Yes | The day, 'YYYY-MM-DD'
time          | Number | Yes | Hours, or the quantity if the salary type's `unitType` is "2". Can be negative but not 0
description   | String | No* | Description. *Required if the salary type has `isDescriptionRequired`

## Update a Salary Deviation

```shell
curl -X PUT "https://app.seventime.se/api/2/salaryDeviations/" \
  -H "Client-Secret: thisismysecretkey" \
  -H "Content-Type: application/json" \
  -d '{"_id":"6b11f0c2a1b2c3d4e5002001","modifiedByUser":"51203146a1b2c3d4e5002004","time":2,"description":"Jour"}'
```

```javascript
let jsonData = {
  _id: '6b11f0c2a1b2c3d4e5002001',
  modifiedByUser: '51203146a1b2c3d4e5002004',
  time: 2,
  description: 'Jour'
};

let options = {
  url: 'https://app.seventime.se/api/2/salaryDeviations',
  json: jsonData,
  headers: {
    "Client-Secret": "thisismysecretkey",
    "Content-Type": "application/json",
    "Accept": 'application/json'
  }
};

request.put(options, function (error, response, body) {
  if (!error && response.statusCode === 200) {
    console.log("Salary deviation updated: _id: " + body._id);
  } else {
    console.error("ERROR! Unable to update salary deviation: " + error);
    console.error(body);
  }
});
```

> The above command returns JSON structured like this:

```json
{
  "_id": "6b11f0c2a1b2c3d4e5002001",
  "timestamp": "2026-11-10T11:00:00.000Z",
  "user": "5f48eb3ea1b2c3d4e5002002",
  "userName": "Anna Andersson",
  "salaryType": "574ed842a1b2c3d4e5002003",
  "salaryTypeName": "Extratid - Komptid",
  "salaryTypeCode": "310",
  "unitType": "1",
  "time": 2,
  "description": "Jour",
  "status": 1,
  "attestedBy": null,
  "isSalaryProcessed": false,
  "salaryCompilation": null,
  "createdAt": "2026-11-10T15:20:11.482Z",
  "updatedAt": "2026-11-11T08:02:45.120Z"
}
```

This endpoint updates a salary deviation. Only the fields in the request are changed. When the request is made as a user who may change but not see the salary deviation, or with an access token without read access, only `_id` is returned.

### HTTP Request

`PUT https://app.seventime.se/api/2/salaryDeviations/`

### PUT Parameters

Parameter | Type | Required? | Description
--------- | ----------- | ----------- | -----------
_id            | String | Yes | Id of the salary deviation
modifiedByUser | String | Yes | Id of the user who changes the salary deviation

The other parameters are the same as when [creating a salary deviation](#create-a-salary-deviation), but none of them is required.

## Delete a Salary Deviation

```shell
curl -X DELETE "https://app.seventime.se/api/2/salaryDeviations/" \
  -H "Client-Secret: thisismysecretkey" \
  -H "Content-Type: application/json" \
  -d '{"_id":"6b11f0c2a1b2c3d4e5002001","deletedByUser":"51203146a1b2c3d4e5002004"}'
```

```javascript
let jsonData = {
  _id: '6b11f0c2a1b2c3d4e5002001',
  deletedByUser: '51203146a1b2c3d4e5002004'
};

let options = {
  url: 'https://app.seventime.se/api/2/salaryDeviations',
  json: jsonData,
  headers: {
    "Client-Secret": "thisismysecretkey",
    "Content-Type": "application/json",
    "Accept": 'application/json'
  }
};

request.delete(options, function (error, response, body) {
  if (!error && response.statusCode === 200) {
    console.log("Salary deviation deleted: _id: " + body._id);
  } else {
    console.error("ERROR! Unable to delete salary deviation: " + error);
    console.error(body);
  }
});
```

> The above command returns JSON structured like this:

```json
{
  "_id": "6b11f0c2a1b2c3d4e5002001"
}
```

This endpoint deletes a salary deviation.

### HTTP Request

`DELETE https://app.seventime.se/api/2/salaryDeviations/`

### DELETE Parameters

Parameter | Type | Required? | Description
--------- | ----------- | ----------- | -----------
_id           | String | Yes | Id of the salary deviation
deletedByUser | String | Yes | Id of the user who deletes the salary deviation
