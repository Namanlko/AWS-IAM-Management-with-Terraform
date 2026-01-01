
# AWS IAM User Management with Terraform

This project automates AWS IAM user management using **Terraform** and a **YAML configuration file**.  Usernames and IAM roles are stored in a YAML file, which Terraform reads to:

- Create IAM users.  
- Generate console login passwords.  
- Attach AWS-managed IAM policies based on assigned roles.  
- Manage everything using Infrastructure as Code (IaC).

This approach enables **secure, scalable, repeatable IAM provisioning** without manual console work.


### 🔧 Tech Stack

- Terraform
- AWS IAM
- YAML


### 📁 Project Structure

```

terraform-aws-iam-user-management/
│
├── main.tf
├── providers.tf
├── terraform.tf 
├── users.yaml
└── README.md

````

### 🧩 YAML File Example (`users.yaml`)

```yaml
users:
  - username: raju
    roles: [AmazonEC2FullAccess]
  - username: sham
    roles: [AmazonS3ReadOnlyAccess]
  - username: baburao
    roles: [AmazonS3ReadOnlyAccess, AmazonEC2FullAccess]
````

### 🚀 What This Terraform Module Does?
- Reads user and role data from YAML.
- Creates IAM Users.
- Generates Console Passwords.
- Attaches AWS-Managed IAM Policies.



### 🛠 Prerequisites
Ensure you have:
- Terraform installed
- AWS credentials configured
- IAM permissions to create users & policies

### ▶️ How To Run
```sh
terraform init
terraform plan
terraform apply [Confirm with yes when prompted].
```

### 🎯 Learning Outcomes

By completing this project, you will learn:

- Terraform for IAM automation
- YAML-based user configuration
- AWS IAM policy handling
- Infrastructure as Code (IaC) best practices
