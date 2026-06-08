# Terraform Enterprise AWS Infrastructure

Terraform project for provisioning a production-style AWS network foundation with modular infrastructure, remote state, secure access patterns, and EC2 deployment.

## What This Project Demonstrates

- Modular Terraform design using separate VPC, security group, and EC2 modules.
- AWS networking with a VPC, public subnets, private subnets, internet gateway, NAT gateway, and route tables.
- Bastion host pattern for controlled SSH access into a private application server.
- Remote Terraform state using S3 with DynamoDB state locking.
- Parameterized configuration through variables and `terraform.tfvars`.
- Clear outputs for VPC, subnet, bastion, and application server details.

## Architecture

```text
User SSH
   |
   v
Public Subnet
   |
   +-- Bastion Host
   |
   +-- NAT Gateway
          |
          v
Private Subnet
   |
   +-- Private EC2 Application Server

Terraform State
   |
   +-- S3 backend
   +-- DynamoDB lock table
```

## Repository Structure

```text
.
|-- backend.tf
|-- main.tf
|-- outputs.tf
|-- providers.tf
|-- variables.tf
|-- terraform.tfvars.example
|-- versions.tf
`-- modules/
    |-- ec2/
    |-- security-group/
    `-- vpc/
```

## Infrastructure Components

| Component | Purpose |
|---|---|
| VPC | Isolated AWS network for the project |
| Public subnets | Host public-facing infrastructure such as the bastion host and NAT gateway |
| Private subnets | Host private application resources |
| Internet gateway | Allows internet access for public subnets |
| NAT gateway | Allows outbound internet access from private subnets |
| Security groups | Restrict SSH and HTTP access between layers |
| Bastion host | Controlled entry point into private infrastructure |
| Private EC2 app server | Internal application server running Nginx through user data |
| S3 backend | Stores Terraform state remotely |
| DynamoDB table | Provides Terraform state locking |

## Security Notes

- SSH access is restricted through `ssh_allowed_cidr`.
- Application server access is limited to the bastion security group.
- App server is deployed in a private subnet.
- Sensitive or environment-specific values should be stored in a local `terraform.tfvars` file and excluded from commits.

## Usage

Copy the example variables file:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Update these values in `terraform.tfvars`:

```hcl
ssh_allowed_cidr = "203.0.113.10/32"
ami_id           = "ami-xxxxxxxxxxxxxxxxx"
key_name         = "your-ec2-keypair-name"
```

Initialize Terraform:

```bash
terraform init
```

Preview the changes:

```bash
terraform plan
```

Apply the infrastructure:

```bash
terraform apply
```

Destroy resources when finished:

```bash
terraform destroy
```

## Key Variables

| Variable | Description |
|---|---|
| `project_name` | Prefix used for resource names and tags |
| `aws_region` | AWS region for deployment |
| `vpc_cidr` | CIDR range for the VPC |
| `public_subnet_cidrs` | CIDR ranges for public subnets |
| `private_subnet_cidrs` | CIDR ranges for private subnets |
| `availability_zones` | Availability zones used for subnet placement |
| `ssh_allowed_cidr` | Trusted CIDR allowed to SSH into the bastion host |
| `ami_id` | AMI used for EC2 instances |
| `instance_type` | EC2 instance size |
| `key_name` | Existing EC2 key pair name |

## Outputs

- VPC ID
- Public subnet IDs
- Private subnet IDs
- Bastion public IP
- Private application server IP

## Recruiter Notes

This project highlights infrastructure-as-code fundamentals: modular design, AWS networking, state management, least-exposure access, and clean documentation for repeatable cloud deployments.
