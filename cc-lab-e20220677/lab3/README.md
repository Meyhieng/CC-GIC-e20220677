# Cloud Lab 3 Submission: AWS Storage Options

* Student name: SAN Meyhieng
* Student ID: e20220677
* Learner Lab user name: SAN_MEYHIENG
* Date completed: 20 Nov 2026

## Part 2.1: Amazon S3

### Bucket list
![Bucket list](images/01-s3-bucket-list.jpg)

### Uploaded files
![Uploaded files](images/02-s3-objects.jpg)

### Static website
![Static website](images/03-s3-website.jpg)

## Part 2.2: Amazon EBS

### Volumes page
![Volumes page](images/04-ebs-volumes.jpg)

### Attached volume (lsblk)
![lsblk](images/05-ebs-lsblk.jpg)

Which device name did your volume get? `nvme1n1`, because the instances are t3 instances and EBS volumes appear as NVMe devices (the root volume is `nvme0n1`).

### File read on instance-2
![File read on instance-2](images/06-ebs-second-instance.jpg)

## Part 2.3: Amazon EFS

### File system and mount targets
![File system and mount targets](images/07-efs-file-system.jpg)

### File created on instance-1
![File created on instance-1](images/08-efs-write.jpg)

### File listed on instance-3
![File listed on instance-3](images/09-efs-read.jpg)

## Questions

1. **After you turned on static website hosting, the endpoint first answered 403 Forbidden. Why, and what changed after you added the bucket policy?**
   Turning off Block Public Access only allows a bucket to become public. Without a policy, nobody except the owner had permission to read the objects, so S3 refused the request. The bucket policy allows `s3:GetObject` for every principal (`*`) on every object in the bucket (`/*`). After I saved it, the endpoint returned the `index.html` page.

2. **`testfile.txt` was still there after you moved Backup Volume to `instance-2`. What would have happened to a file saved on `instance-1`'s root volume after terminating `instance-1`?**
   The file would have been lost. The root volume is deleted when its instance is terminated, while an additional volume such as Backup Volume exists independently of the instance.

3. **Why did you run `mkfs` on `instance-1` but not on `instance-2`?**
   Backup Volume was a new, raw volume with no file system, so on `instance-1` I had to create an ext4 file system before mounting it. After that it already held a file system and my test file. Running `mkfs` again on `instance-2` would have erased the data, so I only mounted it.

4. **Why could `instance-1` and `instance-3` use the EFS file system at the same time, when an EBS volume had to be detached first? Why did they have to be in the subnets of the mount targets?**
   EBS is block storage that behaves like a disk attached to one instance, so I had to detach it before attaching it to another. EFS is a network file system that uses the NFS protocol and allows parallel access from many instances, with file locking to keep data consistent. Instances reach EFS through a mount target, and each instance connects through the mount target in its own Availability Zone. That is why the instances had to be in a zone that has a mount target (us-east-1a and us-east-1b).

5. **For each need, choose S3, EBS or EFS and give one reason.**
   * (a) A website's images: **S3**. It stores objects cheaply, scales without limit, and can serve files over HTTP.
   * (b) The disk of a database server: **EBS**. It gives low-latency block storage that works like a local disk for one instance.
   * (c) A folder shared by several web servers: **EFS**. Many instances can mount the same file system at the same time.

## Problems and how I solved them
* My instances were launched with Amazon Linux 2023 instead of Ubuntu 24.04. The EBS commands are the same, but the EFS client was installed with `sudo dnf install -y amazon-efs-utils` instead of being built from source with `apt-get` and Rust. The updated Task 9 commands of the lab apply to Ubuntu.
* The `mount` command failed with "Failed to resolve" because I typed the placeholder `<fs-id>`, and then a made-up ID. I fixed it by copying the real file system ID from the EFS console, and checking that the mount targets were Available.
* On t3 instances the new disk was `nvme1n1`, not `xvdf`, so I used the device name shown by `lsblk`.
* My screenshots are saved as `.jpg` files instead of `.png`.

## AI note
An AI tool told me that the `<fs-id>` in the lab was only a placeholder to replace with my own file system ID, and that the "Failed to resolve" error meant the ID was wrong. I checked this by copying the ID from the EFS console (`fs-04cae4ce09f190fd0`), after which the mount worked.

## Clean up
* Instances `instance-1`, `instance-2`, `instance-3` terminated.
* `clab-efs` and Backup Volume deleted.
* Security groups `efs-sg` and `ec2instances-sg` deleted.
* S3 bucket emptied and deleted.
