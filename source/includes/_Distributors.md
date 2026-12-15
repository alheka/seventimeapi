# Distributors
## Get Distributors

```shell
curl "https://app.seventime.se/api/2/distributors/?limit=5&page=1" \
  -H "Client-Secret: thisismysecretkey" \
  -H "Content-type: application/json"
```

```javascript
/* Sample with the request library */

let url = "https://app.seventime.se/api/2/distributors/?limit=5&page=1";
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
    "totalResources": 16,
    "totalPages": 4,
    "currentPage": 3
  },
  "data": [
    {
      "_id": "5f6b2e6aa1b2c3d4e5001016",
      "createdAt": "2020-09-23T13:19:42.450Z",
      "updatedAt": "2020-09-24T15:36:45.544Z",
      "name": "UE lev 20200923",
      "distributorNumber": "20",
      "address": "",
      "zipCode": "",
      "city": "",
      "country": "",
      "phone": "",
      "email": "",
      "organizationNumber": "",
      "notes": "",
      "purchaseOrderEmail": "",
      "ourCustomerNumber": "",
      "paymentDays": 30,
      "hasSelfBilling": true,
      "selfBillingSettings": {
        "invoiceDeduction": 5,
        "deductionExpenseItem": "5e74bf09a1b2c3d4e5001017",
        "invoiceNumberSeries": "UELEV23",
        "invoiceCounter": 1,
        "emailForSelfBilling": "email@company.com"
      },
      "isActive": true,
      "isSubContractor": true,
      "createdDate": "2020-09-23T13:19:42.450Z",
      "modifiedDate": "2020-09-23T13:19:42.450Z"
    },
    {
      // ...
    }
  ]
}
```

This endpoint retrieves distributors.

### HTTP Request

`GET https://app.seventime.se/api/2/distributors`

### Query Parameters

Parameter | Default | Description
--------- | ------- | -----------
name                        |  | If specified, distributors that match the parameter will be included.
lastModified                |  | If specified, distributors that have been modified since the specified timestamp will be included (compared with `updatedAt`). Accepted formats: 'YYYY-MM-DD', 'YYYY-MM-DD HH:MM', 'YYYY-MM-DD HH:MM:SS', 'YYYY-MM-DDTHH:MM', 'YYYY-MM-DDTHH:MM:SS'. An invalid value returns HTTP 400
cursor       |  | `first` to page with a cursor instead of `page`, then `meta.nextCursor` from the previous response. Can't be combined with `page`, `sortBy` or `sortDirection`. See [Paging with a cursor](#paging-with-a-cursor)
sortBy                      |  | If specified, a sort will be made on the specified parameter
sortDirection               |  | "ascending" or "descending". If specified and sortBy is specified the sort order will be ascending or descending
limit                       | 100 | Number of distributors per page. Maximum 500
page                        | 1 | Page number


## Get a specific Distributor

```shell
curl "https://app.seventime.se/api/2/distributors/5f6b2e6aa1b2c3d4e5001018" \
  -H "Client-Secret: thisismysecretkey" \
  -H "Content-type: application/json"
```

```javascript
/* Sample with the request library */

let url = "https://app.seventime.se/api/2/distributors/5f6b2e6aa1b2c3d4e5001018";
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
    "selfBillingSettings": {
      "invoiceDeduction": 5,
      "deductionExpenseItem": "5e74bf09a1b2c3d4e5001019",
      "invoiceNumberSeries": "UELEV23",
      "invoiceCounter": 1,
      "emailForSelfBilling": "email@company.com"
    },
    "_id": "5f6b2e6aa1b2c3d4e5001018",
    "createdAt": "2020-09-23T13:19:42.450Z",
    "updatedAt": "2020-09-24T15:36:45.544Z",
    "name": "UE lev 20200923",
    "distributorNumber": "20",
    "address": "",
    "zipCode": "",
    "city": "",
    "country": "",
    "phone": "",
    "email": "",
    "organizationNumber": "",
    "notes": "",
    "purchaseOrderEmail": "",
    "ourCustomerNumber": "",
    "paymentDays": 30,
    "hasSelfBilling": true,
    "isActive": true,
    "isSubContractor": true,
    "createdDate": "2020-09-23T13:19:42.450Z",
    "modifiedDate": "2020-09-23T13:19:42.450Z"
  }
}
```

This endpoint retrieves a specific distributor.


### HTTP Request

`GET https://app.seventime.se/api/2/distributors/<_id>`

### URL Parameters

Parameter | Description
--------- | -----------
_id | The _id of the distributor to retrieve


## Get Distributor Contact Persons

```shell
curl "https://app.seventime.se/api/2/distributorContactPersons/?distributor=5f6b2e6aa1b2c3d4e5001018" \
  -H "Client-Secret: thisismysecretkey" \
  -H "Content-type: application/json"
```

```javascript
/* Sample with the request library */

let url = "https://app.seventime.se/api/2/distributorContactPersons/?distributor=5f6b2e6aa1b2c3d4e5001018";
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
    "totalResources": 8,
    "totalPages": 1,
    "currentPage": 1
  },
  "data": [
    {
      "_id": "5fca23dfa1b2c3d4e5001020",
      "name": "Kontaktperson 1",
      "title": "",
      "workPhone": "",
      "cellPhone": "",
      "email": "",
      "distributor": "5f6b2e6aa1b2c3d4e5001018",
      "distributorName": "UE lev 20200923",
      "mainContact": false,
      "isActive": true,
      "createdDate": "2020-12-04T10:13:03.965Z",
      "modifiedDate": "2020-12-04T10:13:03.965Z"
    },
    {
      // ...
    }
  ]
}
```

This endpoint retrieves distributor contact persons.

### HTTP Request

`GET https://app.seventime.se/api/2/distributorContactPersons/?distributor=5f6b2e6aa1b2c3d4e5001018`

### Query Parameters

Parameter | Default | Description
--------- | ------- | -----------
distributor                 |  | Id of the distributor (24 characters). This field must be included, otherwise HTTP status 400 is returned
sortBy                      |  | If specified, a sort will be made on the specified parameter
sortDirection               |  | "ascending" or "descending". If specified and sortBy is specified the sort order will be ascending or descending


## Create a Distributor

```shell
curl -X POST "https://app.seventime.se/api/2/distributors/" \
  -H "Client-Secret: thisismysecretkey" \
  -H "Content-Type: application/json" \
  -d '{"name":"DistributorName"}'
```

```javascript
let jsonData = {
  name: 'DistributorName'
};

let options = {
  url: 'https://app.seventime.se/api/2/distributors',
  json: jsonData,
  headers: {
    "Client-Secret": "thisismysecretkey",
    "Content-Type": "application/json",
    "Accept": 'application/json'
  }
};

request.post(options, function (error, response, body) {
  if (!error && response.statusCode === 200) {
    console.log(body);
  } else {
    console.error("ERROR! Unable to create distributor: " + error);
    console.error(body);
  }
});
```

> The above command returns JSON structured like this:

```json 
{
  "_id": "62f3a242a1b2c3d4e5001021",
  "name": "Distributor Test",
  "distributorNumber": "123456",
  "address": "test 1",
  "zipCode": "12345",
  "city": "Båstad",
  "country": "SE",
  "phone": "0412412412",
  "email": "132312kewkewa",
  "organizationNumber": "12345688",
  "vatNumber": "90",
  "bankgiro": "eeee",
  "plusgiro": "bbbbb",
  "notes": "testartestar testar",
  "purchaseOrderEmail": "test@testing.com",
  "ourCustomerNumber": "031239",
  "paymentDays": 45,
  "isSubContractor": true,
  "hasSelfBilling": true,
  "selfBillingSettings": {
    "invoiceDeduction": 10,
    "invoiceNumberSeries": "SE",
    "invoiceCounter": 12,
    "emailForSelfBilling": "llllllll"
  },
  "isActive": false,
  "createdDate": "2022-08-10T12:49:26.716Z",
  "modifiedDate": "2022-08-10T12:49:26.718Z",
  "documents": [],
  "__v": 0
}

```

This endpoint creates a distributor

### HTTP Request

`POST https://app.seventime.se/api/2/distributors/`

### POST Parameters

Parameter | Type    | Required? | Description
--------- |---------| ----------- | -----------
name                | String  | Yes | Name of the distributor. Must be unique (case insensitive), otherwise an error will be returned
distributorNumber   | String  | No  | Distributor number
address             | String  | No  | Address of the distributor
zipCode             | String  | No  | Zip code of the distributor
city                | String  | No  | City of the distributor
country             | String  | No  | Country of the distributor
phone               | String  | No  | Phone number of the distributor
webAddress          | String  | No  | Web address of the distributor
email               | String  | No  | Email of the distributor
organizationNumber  | String  | No  | Organization number for the distributor
vatNumber           | String  | No  | VAT number for the distributor
bankgiro            | String  | No  | Bankgiro for distributor
plusgiro            | String  | No  | Plusgiro for distributor
IBAN                | String  | No  | IBAN for distributor
BIC                 | String  | No  | BIC for distributor
notes               | String  | No  | Notes
purchaseOrderEmail  | String  | No  | The purchase order email
ourCustomerNumber   | String  | No  | Your customer number for the distributor
paymentDays         | Number  | No  | Number of payment days
isSubContractor     | Boolean | No  | Is it a sub contractor?
hasSelfBilling      | Boolean | No  | Should the distributor have self billing?
selfBillingSettings | Object  | No  | Object containing information about self billing. See below for more details.
isActive            | Boolean | No  | Should the distributor be active?

**Attributes for selfBillingSettings**

Parameter | Type | Required? | Description
--------- | ----------- | ----------- | -----------
invoiceDeduction          | Number | No | Invoice deduction
deductionExpenseItem      | String | No | Id of the expense item used for the deduction
invoiceNumberSeries       | String | No | Invoice number series
invoiceCounter            | Number | No | Invoice counter
emailForSelfBilling       | String | No | Email for self billing


## Update a Distributor

```shell
curl -X PUT "https://app.seventime.se/api/2/distributors/" \
  -H "Client-Secret: thisismysecretkey" \
  -H "Content-Type: application/json" \
  -d '{"_id":"62f3a242a1b2c3d4e5001021","name":"New distributor name"}'
```

```javascript
let jsonData = {
  _id: '5fbcfe75a1b2c3d4e5001022',
  name: 'New distributor name'
};

let options = {
  url: 'https://app.seventime.se/api/2/distributors',
  json: jsonData,
  headers: {
    "Client-Secret": "thisismysecretkey",
    "Content-Type": "application/json",
    "Accept": 'application/json'
  }
};

request.put(options, function (error, response, body) {
  if (!error && response.statusCode === 200) {
    console.log(body);
    console.log("Distributor updated: _id: " + body._id);
  } else {
    console.error("ERROR! Unable to update distributor: " + error);
    console.error(body);
  }
});
```

> The above command returns JSON structured like this:

```json 
{
  "_id": "62f3a242a1b2c3d4e5001021",
  "name": "New distributor name",
  "distributorNumber": "123456",
  "address": "test 1",
  "zipCode": "12345",
  "city": "Båstad",
  "country": "SE",
  "phone": "0412412412",
  "email": "132312kewkewa",
  "organizationNumber": "12345688",
  "vatNumber": "90",
  "bankgiro": "eeee",
  "plusgiro": "bbbbb",
  "notes": "testartestar testar",
  "purchaseOrderEmail": "test@testing.com",
  "ourCustomerNumber": "031239",
  "paymentDays": 45,
  "isSubContractor": true,
  "hasSelfBilling": true,
  "selfBillingSettings": {
    "invoiceDeduction": 10,
    "invoiceNumberSeries": "SE",
    "invoiceCounter": 12,
    "emailForSelfBilling": "llllllll"
  },
  "isActive": false,
  "createdDate": "2022-08-10T12:49:26.716Z",
  "modifiedDate": "2022-08-10T12:49:26.718Z",
  "documents": [],
  "__v": 0
}
"Distributor updated: _id: 62f3a242a1b2c3d4e5001021"
```

This endpoint updates a distributor

### HTTP Request

`PUT https://app.seventime.se/api/2/distributors/`

### PUT Parameters
The table below shows the required fields, and `name`, which is required when a distributor is created. Other available fields can be found in the section 'Create a Distributor'.

Parameter | Type | Required? | Description
--------- | ----------- | ----------- | -----------
_id             | String | Yes | Id of the distributor
name            | String | No  | Name of the distributor. Must not be used by another distributor (case insensitive) and cannot be empty. If not specified, the current name is kept
