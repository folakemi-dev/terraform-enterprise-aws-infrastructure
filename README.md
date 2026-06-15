# Enterprise AWS Infrastructure with Terraform

## Overview

This project demonstrates the provisioning of production-style AWS infrastructure using Terraform and Infrastructure as Code (IaC).

The infrastructure includes a custom VPC, public and private subnets, Internet Gateway, NAT Gateway, route tables, security groups, bastion host, private application server, remote Terraform state, and state locking.

## Technologies

* Terraform
* AWS
* Amazon EC2
* Amazon VPC
* S3
* DynamoDB
* Nginx
* AWS CLI

## Key Features

* Infrastructure as Code
* Modular Terraform Design
* Remote State Management
* State Locking
* Public & Private Networking
* Bastion Host Architecture
* Automated EC2 Provisioning
* Nginx Bootstrap with User Data
* Infrastructure Validation
* Automated Cleanup

## Architecture

```text
Terraform
    │
    ▼
AWS
    │
    ▼
VPC
├── Public Subnet
│      └── Bastion Host
│
└── Private Subnet
       └── Application Server
              │
              ▼
           NAT Gateway
              │
              ▼
        Internet Gateway
```

## Project Highlights

* Configured remote Terraform state using Amazon S3
* Implemented state locking with DynamoDB
* Built reusable Terraform modules
* Created secure VPC networking
* Deployed bastion and private application servers
* Automated Nginx installation using user data
* Validated infrastructure through SSH and connectivity tests
* Performed infrastructure cleanup using Terraform destroy

## Documentation

* Architecture → docs/project-architecture.md
* Troubleshooting → docs/troubleshooting.md
* Cost Control → docs/cost-control.md

## Author

Folakemi Oladipupo
