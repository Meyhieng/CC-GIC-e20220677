# Cloud Lab 5 Submission: AWS Database Lab

- **Student name:** SAN Meyhieng
- **Student ID:** e20220677
- **Learner Lab user name:** SAN_MEYHIENG
- **Date completed:** 28 November 2026

---

## 1. Security Group Rules

`aws-database-options-security-group` with its inbound rules (SSH port 22, Custom TCP ports 8000 and 5173) and its outbound rule.

![Security group rules](images/01-security-group.png)

## 2. EC2 Instance Running

`aws-database-options-lab-instance` in the **Running** state with `aws-database-options-security-group` attached.

![EC2 instance running](images/02-ec2-running.png)

## 3. S3 Bucket

My `clab-imagestore-661172118592` bucket with Block all public access turned off and the bucket policy visible.

![S3 bucket permissions](images/03-s3-bucket.png)

## 4. RDS DB Instance

`aws-dbo-sql` with the status **Available** and its endpoint visible.

![RDS DB instance](images/04-rds-sql.png)

## 5. Aurora DB Status

The `aws-dbo-aurora` cluster with the status **Available** and its writer and reader endpoints visible.

![Aurora DB status](images/05-aurora-cluster.png)

## 6. DynamoDB Table

The `posts` table with the status **Active** and its partition key `post_id` visible.

![DynamoDB table](images/06-dynamodb-table.png)

## 7. Application Configuration and Testing

The EC2 instance terminal after `npm start`, showing that the application started.

![Application started in the terminal](images/07-app-start.png)

The application running in my browser at `http:44.202.52.1:5173`, with the address bar visible.

![Application in the browser](images/08-app-browser.png)

## 8. Final Infrastructure

One collage of the resources I created: EC2 instance, security group, RDS and Aurora databases, DynamoDB table and S3 bucket.

![Final infrastructure](images/09-final-infrastructure.png)

## 9. Signup and Sample Post

The signup or login page and a sample post I created.

![Signup and sample post](images/10-signup-post.png)

## Errors and troubleshooting

I did not meet any error messages during this lab.

---

## Questions

1. **Signup writes to the Aurora writer endpoint and login reads from the reader endpoint. Your cluster has no Aurora Replica. Which instance answers the reader endpoint, and why does the application still work?**
   With no replica, the cluster has only one DB instance, the writer. The reader endpoint sends its connections to that same instance, because no other instance is available. The application still works, because the user created at signup and the user read at login are in the same database. With a replica, the reader endpoint would spread read requests over the replicas and reduce the load on the writer.

2. **A post is split between the `user_post` table in RDS and the `posts` table in DynamoDB. What does each one store, and how does `/get_posts` join them?**
   The `user_post` table stores the post ID and the username of the author. The `posts` table in DynamoDB stores the post content: `post_id`, `title`, `content` and, when there is an image, the `media` URL. The `/get_posts` route first selects `id` and `username` from `user_post`. Then, for each ID, it reads the item from DynamoDB with the same value as `post_id`, adds the username to it, and returns the list of combined posts.

3. **The post ID is the username followed by the time (`%H:%M:%S`). What happens if the same user publishes two posts in the same second, or on two different days at the same time?**
   Both posts get the same ID. The `id` column of `user_post` is the primary key, so the second `INSERT` fails with a duplicate key error and the route returns "Error creating Post". The second post is not saved, and the same happens if a user posts at the same time of day on another day, because the ID has no date. A unique value such as a UUID, or a timestamp with the date and milliseconds, would avoid it.

4. **Why does the post content go into DynamoDB instead of a SQL table, according to the lab's database design?**
   Posts do not all have the same fields: some have an attached image and some do not. DynamoDB is a NoSQL database where every item can have different attributes, so a post without `media` does not need an empty column. The SQL tables are used for data that is always structured in the same way, such as users and the post index.

5. **The `users` table stores the password exactly as the user typed it, and the S3 bucket allows anyone to read its objects. Name one risk of each choice.**
   - Plain text passwords: anyone who gets access to the database, through a leak or an administrator, can read every user's password and try it on other websites. Passwords should be stored as salted hashes.
   - Public bucket: anyone who knows or guesses an object URL can read the file, so private images are exposed and can be copied, and the bucket owner pays for the traffic. A private bucket with signed URLs would limit access.

## Clean up

- [x] EC2 instance terminated and `aws-database-options-security-group` deleted.
- [x] RDS instance `aws-dbo-sql` and Aurora cluster `aws-dbo-aurora` deleted.
- [x] S3 bucket emptied and deleted.
- [x] DynamoDB table `posts` deleted.
