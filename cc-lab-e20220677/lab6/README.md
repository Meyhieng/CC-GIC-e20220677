# Cloud Lab 6 Submission: S3 Events with AWS Lambda

* Student name: SAN Meyhieng
* Student ID: e20220677
* Learner Lab user name: SAN_MEYHIENG
* Bucket name: my-bucket-661172118592
* Date completed: 11 Dec 2026

## Files sorted by type
![S3 bucket with the file moved into its type folder](images/01-s3-organized.png)

I uploaded EDIT: flower.jpg, blue.jpg, index.txt and week-01.pdf, one at a time. The function created one folder for each file type, for example EDIT: png/, txt/ and pdf/, and moved each file into the folder of its type.

## CloudWatch logs
![CloudWatch log events](images/02-cloudwatch-logs.png)

## Function code
My function code is in [lambda_function.py](lambda_function.py).

## Questions

1. **Describe, step by step, what happens from the moment you click Upload until the log line appears in CloudWatch. Name each AWS service involved.**
   1. I click Upload and **Amazon S3** stores the file in my bucket. This is a PUT event.
   2. Because of the trigger, S3 sends an event notification that contains the bucket name and the object key to **AWS Lambda**.
   3. Lambda starts my function and runs it with the permissions of the **IAM** role `LabRole`.
   4. The function reads the bucket name and the key from the event, finds the file type from the extension, copies the object into the folder of its type with `copy_object`, and deletes the original with `delete_object`, because S3 has no "move" operation.
   5. The function lists the objects of the bucket, counts the files of each folder, and prints lines such as `We have 1 png file(s).`
   6. Lambda sends everything the function prints to **Amazon CloudWatch Logs**, where it appears as log events in the log stream of the function.

2. **Why was the trigger limited to PUT events? What would happen with All object create events?**
   The function writes into the same bucket that triggers it. An upload is a PUT event, but the function's `copy_object` is a Copy event. Because the trigger listens only to PUT, the function's own copy does not start the function again. With All object create events, every copy would start the function again. With this code, the second run tries to copy the object onto itself, which S3 refuses, so it fails and Lambda retries it. With code that wrote a new key each time, it would become an endless loop that costs money.

3. **The function uses `LabRole`. Which two permissions does this role need for the function to work?**
   * Permission to use S3 objects in the bucket: read, copy, delete and list them (`s3:GetObject`, `s3:PutObject`, `s3:DeleteObject`, `s3:ListBucket`).
   * Permission to write logs to CloudWatch Logs (`logs:CreateLogGroup`, `logs:CreateLogStream`, `logs:PutLogEvents`), so the function's output can be seen.

4. **You never started or stopped a server in this lab. Who runs your code, and what do you pay for?**
   AWS runs my code. Lambda is serverless: AWS manages the servers and starts the function only when an event arrives. I pay only for the number of requests and for the compute time used, which is the duration of the run multiplied by the memory of the function. When no file is uploaded, nothing runs and there is no compute cost. S3 storage and CloudWatch logs are charged separately.

## Problems and how I solved them
I did not meet any problem during this lab.

## AI note
An AI tool told me to use only PUT as the trigger event, because the function's own copy would otherwise start it again. I checked this by reading the lab's explanation of the PUT and Copy events, and by uploading files one at a time and seeing in the logs that every upload ran the function once.

## Clean up
* Lambda function deleted.
* S3 bucket emptied and deleted.
