# Project Architecture

This project creates a VPC-based AWS environment with one public entry point and one private application instance.

## Flow

```text
User workstation
  |
  | SSH to bastion
  v
Public subnet
  |
  +-- Bastion host
        |
        | SSH / HTTP to private instance
        v
Private subnet
  |
  +-- Application server
        |
        | Outbound package updates
        v
NAT Gateway
```

## Modules

| Module | Purpose |
| --- | --- |
| `modules/vpc` | VPC, subnets, Internet Gateway, NAT Gateway, route tables, and associations |
| `modules/security-group` | Bastion and application security groups |
| `modules/ec2` | Bastion instance, private application instance, and Nginx bootstrap |

## Design Notes

- The bastion host is placed in a public subnet.
- The application server is placed in a private subnet.
- The application server does not get a public IP.
- The private security group allows SSH and HTTP from the bastion security group.
- The NAT Gateway lets the private instance download packages during bootstrap.
- Terraform state is configured for S3 with DynamoDB locking.
