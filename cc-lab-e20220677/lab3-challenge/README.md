# Cloud Lab 3 Challenge Submission: Secure S3 Bucket

* Student name: SAN Meyhieng
* Student ID: e20220677
* Learner Lab user name: SAN_MEYHIENG
* Bucket name: clab-datastore-661172118592
* Date completed: 20 Nov 2026

## 1. Bucket
![Bucket](images/01-bucket.png)

## 2. Object ownership
![Object ownership](images/02-object-ownership.png)

## 3. Public access policy
![Bucket policy](images/03a-bucket-policy.png)
![Public object](images/03b-public-object.png)
![Private object](images/03c-private-object.png)

My policy is in [bucket-policy.json](bucket-policy.json). The line that limits public access to the `public/` folder is `"Resource": "arn:aws:s3:::clab-datastore-661172118592/public/*"`. The policy gives `s3:GetObject` to everyone only for keys that begin with `public/`, so the root and every other prefix stay private.

## 4. Versioning
![Versioning](images/04-versioning.png)

## 5. Lifecycle rule
![Lifecycle rule](images/05-lifecycle.png)

## Questions

1. **You turned off parts of Block Public Access for this bucket. Why was that needed, and why is it still safe for the objects outside `public/`?**
   Block Public Access overrides every policy, so while the two settings about bucket policies were on, my policy could not make anything public. I turned off only those two, so a bucket policy is allowed to grant public read. The two ACL settings stay on, so no object can be made public by an ACL. Objects outside `public/` stay private because the policy only names `public/*`. My test showed it: `public/index.html` loaded, and `private.txt` in the root returned AccessDenied.

2. **What is a noncurrent version? Give an example from your own test.**
   A noncurrent version is an older version of an object that has been replaced by a newer upload with the same key. In my test I uploaded `public/index.html` with "version 1", enabled versioning, then uploaded it again with "version 2". Version 2 became the current version, and version 1 became a noncurrent version.

3. **Why move noncurrent versions to S3 Standard-IA instead of deleting them?**
   Old versions are still useful, for example to recover a page after a bad update. Standard-IA costs less per GB than Standard for data that is rarely read, so keeping them there is cheaper than keeping them in Standard, and they are still available. Deleting them would remove the history the content team wants to keep.

## AI note
An AI tool told me that the `public/*` in the policy's Resource limits public read to that folder, and that I should test with the Object URL and not the console's Open button, because Open uses my own login. I checked it by loading both Object URLs in a browser: the public file loaded and the private file returned AccessDenied.

## Clean up
* All object versions deleted and the bucket deleted.
