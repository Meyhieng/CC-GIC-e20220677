# Cloud Lab 7 Submission: API Gateway and DynamoDB

* Student name: SAN Meyhieng
* Student ID: e20220677
* Learner Lab user name: SAN_MEYHIENG
* Date completed: 18 Dec 2026

## 1. DynamoDB table
![Fruits table](images/01-dynamodb-table.png)

## 2. Table items
![Table items](images/02-dynamodb-items.png)

## 3. REST API resources
![API resources](images/03-api-resources.png)

## 4. GET mapping template
![GET mapping template](images/04-get-mapping-template.png)

## 5. POST /fruit
![POST request](images/05-post-request.png)

## 6. GET /fruit/{name}
![GET request](images/06-get-request.png)

## 7. Stage and Invoke URL
![Stage v1](images/07-stage.png)

## Scripts

* [populate_table.py](populate_table.py)
* [get_fruit.py](get_fruit.py)
* [add_fruit.py](add_fruit.py)

## Questions

1. **`Apple / Red` and `Apple / Green` are two separate items. Why does DynamoDB accept two items with the same `Name`?**
   The primary key of the `Fruits` table is composite: the partition key `Name` plus the sort key `Color`. DynamoDB requires the combination of the two to be unique, not each value alone. `Apple / Red` and `Apple / Green` have different sort keys, so they are different items, and they are stored under the same partition key.

2. **Your API's `GET` method sends a `POST` request to DynamoDB. Explain why.**
   The `GET` belongs to the client side of my REST API: it is how a client asks for a fruit. The DynamoDB service has its own API, in which every operation (`GetItem`, `PutItem`, ...) is sent as an HTTP `POST` request that names the action. So in the integration request I chose the HTTP method `POST` and the action `GetItem`, and API Gateway translates the client's `GET /fruit/{name}` into that `POST` call.

3. **What does a mapping template do? Use your GET template as the example: where does each value come from?**
   A mapping template converts the request that API Gateway receives into the format the backend expects. DynamoDB's `GetItem` needs JSON with `TableName` and `Key`, which is not what a plain `GET` request contains. In my GET template, `TableName` is the fixed text `Fruits`. `Key.Name` comes from `$input.params('name')`, which reads the `{name}` path parameter (mapped from `method.request.path.name`). `Key.Color` comes from `$input.params('color')`, which reads the `color` query string parameter (mapped from `method.request.querystring.color`).

4. **What happened when you called `GET /fruit/Apple` without the `color` parameter? Why?**
   DynamoDB answered with a `ValidationException`: "One or more parameter values are not valid. The AttributeValue for a key attribute cannot contain an empty string value. Key: Color". The `color` parameter was missing, so the template put an empty string in `Key.Color`. `GetItem` needs the whole primary key (`Name` and `Color`), and a key attribute cannot be empty, so DynamoDB refused the request. The parameter was marked as required in the method request, but API Gateway only enforces that with a request validator, so the call went through to DynamoDB.

5. **This API has no server and no Lambda function. Name one advantage and one limit of integrating API Gateway directly with DynamoDB.**
   * Advantage: there is no code or server to write, deploy and maintain, so it is simpler, cheaper and has fewer parts that can fail. I pay only per API request and per DynamoDB operation.
   * Limit: all the logic must fit in mapping templates, so there is no real input validation, no business rules, and no friendly error handling. As question 4 showed, the client sees the raw DynamoDB error message.

## Problems and how I solved them
When I created the GET method, API Gateway showed "Invalid ARN specified in the request". The Execution role field did not hold a valid ARN. I fixed it by copying the full ARN of `LabRole` from IAM → Roles with the copy button and pasting it into the field.

## AI note
An AI tool told me that the "Invalid ARN" error came from the Execution role field and that I should paste the full ARN of `LabRole` copied from IAM, in the form `arn:aws:iam::<account-id>:role/LabRole`. I checked it by copying the ARN from the IAM console, after which the method was created without error.

## Clean up

* `FruitsAPI` deleted.
* `Fruits` table deleted.
