# AWS VPC Infrastructure with Terraform

## Overview

This project demonstrates how to provision a complete AWS networking environment using **Terraform**. The infrastructure is organized into separate Terraform files based on functionality, making the code easier to understand, maintain, and extend.

The project was built as part of my Cloud Engineering learning journey to gain hands-on experience with **Infrastructure as Code (IaC)** and AWS networking.

---

## Features

* Custom AWS VPC
* Two Public Subnets
* Two Private Subnets
* Internet Gateway
* NAT Gateway
* Public & Private Route Tables
* Route Table Associations
* Security Group for EC2 instances
* Four EC2 instances

  * Public Subnet A
  * Public Subnet B
  * Private Subnet A
  * Private Subnet B
* SSH Key Pair generated automatically using Terraform
* Reusable variables using `dev.tfvars`
* Centralized tagging using Terraform Locals
* Outputs for important infrastructure information

---

## Project Structure

```text
.
├── compute.tf
├── dev.tfvars
├── locals.tf
├── networking.tf
├── outputs.tf
├── provider.tf
├── variables.tf
└── README.md
```

### File Description

| File            | Purpose                                                                       |
| --------------- | ----------------------------------------------------------------------------- |
| `provider.tf`   | Configures the AWS provider and Terraform provider requirements               |
| `variables.tf`  | Defines input variables used throughout the project                           |
| `dev.tfvars`    | Stores deployment-specific values such as AWS region and network CIDRs        |
| `locals.tf`     | Contains reusable local values such as common resource tags                   |
| `networking.tf` | Creates the VPC, subnets, route tables, Internet Gateway and NAT Gateway      |
| `compute.tf`    | Creates the EC2 instances, security group, SSH key pair and local private key |
| `outputs.tf`    | Displays useful information after deployment                                  |

---

## Architecture

```text
                         Internet
                             |
                     Internet Gateway
                             |
                    Public Route Table
                             |
        +--------------------+--------------------+
        |                                         |
 Public Subnet A                           Public Subnet B
        |                                         |
   EC2 Instance                             EC2 Instance
        |                                         |
        +--------------------+--------------------+
                             |
                        NAT Gateway
                             |
                    Private Route Table
                             |
        +--------------------+--------------------+
        |                                         |
 Private Subnet A                          Private Subnet B
        |                                         |
   EC2 Instance                             EC2 Instance
```

---

## Technologies Used

* Terraform
* AWS
* Amazon VPC
* Amazon EC2
* Internet Gateway
* NAT Gateway
* Route Tables
* Security Groups
* SSH Key Pair

---

## Skills Demonstrated

* Infrastructure as Code (IaC)
* AWS Networking
* Terraform Variables
* Terraform Locals
* Resource Dependencies
* Public and Private Subnet Design
* EC2 Provisioning
* Security Group Configuration
* Terraform Outputs
* Code Organization

---

## Deployment

Initialize Terraform:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Review the execution plan:

```bash
terraform plan -var-file="dev.tfvars"
```

Deploy the infrastructure:

```bash
terraform apply -var-file="dev.tfvars"
```

Destroy the infrastructure:

```bash
terraform destroy -var-file="dev.tfvars"
```

---

## Notes

* The SSH private key (`terraform-vpc-key.pem`) is generated locally and is **not committed** to the repository.
* Terraform state files are excluded from version control.
* This project is intended for learning and demonstrating Terraform best practices for AWS networking.

---

## Future Improvements

* Convert the infrastructure into reusable Terraform modules.
* Add Application Load Balancer (ALB).
* Add Auto Scaling Groups.
* Deploy a three-tier application.
* Use a remote Terraform backend with S3 and DynamoDB.
* Integrate CI/CD using GitHub Actions.

---

## Author

**Tauqeer Ali**

Cloud Engineering Student | AWS | Terraform | Docker | Kubernetes (Learning)
