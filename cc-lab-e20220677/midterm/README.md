# Midterm Practical Exam: Variant 11 (Two-Tier Canteen Menu: Web Server and Private RDS)

- **Student name:** SAN Meyhieng
- **Student ID:** e20220677
- **Learner Lab user name:** SAN_MEYHIENG
- **Date completed:** 04 Saturday 2026

## 1. VPC, Route Tables & DB Subnet Group
![shop-vpc subnets and the private route table](images/01-shop-vpc-db-routes.png)

## 2. Security Group Chaining
![shopdb-sg allows 3306 from shopweb-sg only](images/02-shopdb-sg-inbound.png)

## 3. Private RDS MySQL
![shop-db connectivity](images/03-shop-db-connectivity.png)
![shop-db configuration](images/04-shop-db-configuration.png)
![Endpoint resolves to a private address](images/05-endpoint-private-dns.png)

## 4. Locked Credentials
![db.cnf root-only and the query](images/06-credentials-locked.png)

## 5. Menu Page from the Database
![menu.html with 4 dishes](images/07-menu-page.png)
![5th dish appears after re-rendering](images/08-new-dish-live.png)

## 6. README Question
**Why shop-web can reach 10.85.x.x and your laptop cannot:**
10.85.x.x is a private address that only exists inside shop-vpc. shop-web is in the same VPC and shopdb-sg allows port 3306 from shopweb-sg, so it can connect. My laptop is on the internet with no route to a private address, and the database is not publicly accessible, so it can only resolve the name and cannot connect.

## Clean-Up Confirmation
- [x] `shop-db` (no final snapshot), `shop-web`, `shop-db-subnets`, `shopdb-sg`, `shopweb-sg`, `shop-igw`, and `shop-vpc` deleted.
