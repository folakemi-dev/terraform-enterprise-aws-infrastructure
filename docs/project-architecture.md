# Project Architecture

```text
Terraform
    │
    ▼
Amazon AWS
    │
    ▼
VPC
├── Public Subnet
│      │
│      ▼
│  Bastion Host
│
└── Private Subnet
       │
       ▼
Application Server
       │
       ▼
 NAT Gateway
       │
       ▼
Internet Gateway
```

## Components

* S3 Backend for Terraform State
* DynamoDB State Locking
* Custom VPC
* Public & Private Subnets
* Internet Gateway
* NAT Gateway
* Route Tables
* Security Groups
* Bastion Host
* Private Application Server

## Design Principles

* Infrastructure as Code
* Least Privilege Access
* Network Isolation
* Modular Design
* Reusability
* Secure Administration
