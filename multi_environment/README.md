# 🚀 Multi-Environment Terraform Architecture

## 📌 Project Overview

This project demonstrates a **production-style Terraform setup** using reusable modules to deploy infrastructure across multiple environments:

* **dev**
* **staging**
* **prod**

The architecture follows best practices such as:

* Modular design
* Remote state management (S3)
* State locking (DynamoDB)
* Environment isolation

---

## 🏗️ Architecture

Each environment provisions:

* VPC
* Public Subnet
* Internet Gateway
* Route Table & Association
* Security Group
* EC2 Instance
* S3 Bucket

Terraform modules are reused across all environments with environment-specific configurations.

---

## 📂 Project Structure

```
MultiEnv-Terraform/
├── modules/
│   ├── vpc/
│   ├── sg/
│   ├── ec2/
│   └── s3/
│
├── env/
│   ├── dev/
│   ├── staging/
│   └── prod/
│
├── .gitignore
└── README.md
```

---

## 🔁 Terraform Backend

Terraform state is stored remotely using:

* **S3 Bucket** → state storage
* **DynamoDB Table** → state locking

### Example structure in S3:

```
bucket-name/
├── dev/terraform.tfstate
├── staging/terraform.tfstate
└── prod/terraform.tfstate
```

---

## ⚙️ Prerequisites

* Terraform installed
* AWS CLI configured (`aws configure`)
* IAM permissions for:

  * EC2
  * S3
  * VPC
  * DynamoDB

---

## 🚀 Usage

### 1. Navigate to environment

```
cd env/dev
```

### 2. Initialize Terraform

```
terraform init
```

### 3. Preview changes

```
terraform plan
```

### 4. Apply infrastructure

```
terraform apply
```

---

## 🔐 SSH Access

After deployment:

```
ssh -i <key.pem> ec2-user@<public_ip>
```

---

## 🌍 Environment Configuration

Each environment has its own:

* `terraform.tfvars`
* `backend.tf`

Example differences:

| Environment | Instance Type |
| ----------- | ------------- |
| dev         | t3.small      |
| staging     | t3.medium     |
| prod        | t3.large      |

---

## 🧠 Key Concepts Demonstrated

* Terraform Modules
* Remote Backend (S3)
* State Locking (DynamoDB)
* Multi-Environment Setup
* Dependency Management
* Infrastructure as Code (IaC)

---

## ⚠️ Best Practices Followed

* State file is **not stored in Git**
* `.pem` keys are excluded
* Reusable modules used
* Environment-specific configs separated
* Tags applied consistently

---

## 📌 Notes

* S3 bucket names must be globally unique
* Backend bucket is shared across environments with different keys
* Application resources (like S3 buckets) should be environment-specific

---

## 📈 Future Improvements

* CI/CD integration (GitHub Actions / Jenkins)
* Load Balancer (ALB)
* Auto Scaling Group
* RDS module
* Terraform Workspaces

---

## 👨‍💻 Author

Brindha 
