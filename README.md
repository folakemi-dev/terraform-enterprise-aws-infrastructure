# Enterprise AWS Infrastructure with Terraform

Terraform configuration for a small AWS environment with remote state, a custom VPC, public and private subnets, a bastion host, and a private EC2 instance running Nginx.

The setup uses S3 for Terraform state and DynamoDB for state locking. The application instance is kept in a private subnet and is accessed through the bastion host.

## Architecture

```text
Internet
  |
  v
Internet Gateway
  |
  v
Public subnet
  |
  +-- Bastion EC2 instance
        |
        v
Private subnet
  |
  +-- Private EC2 instance running Nginx
        |
        v
NAT Gateway for outbound updates
```

## What It Creates

- VPC with DNS support enabled.
- Public and private subnets across two availability zones.
- Internet Gateway and NAT Gateway.
- Public and private route tables.
- Bastion security group.
- Private application security group.
- Bastion EC2 instance.
- Private EC2 instance with Nginx installed through user data.
- Outputs for the bastion public IP and private application IP.

## Repository Structure

```text
.
|-- backend.tf
|-- backend.hcl.example
|-- main.tf
|-- outputs.tf
|-- providers.tf
|-- terraform.tfvars.example
|-- variables.tf
|-- versions.tf
|-- docs/
|   |-- cost-control.md
|   |-- project-architecture.md
|   `-- troubleshooting.md
|-- modules/
|   |-- ec2/
|   |-- security-group/
|   `-- vpc/
`-- screenshots/
```

## Requirements

- Terraform 1.5 or newer.
- AWS CLI configured locally.
- An existing EC2 key pair in the target AWS region.
- An Amazon Linux compatible AMI in the target AWS region.
- An S3 bucket and DynamoDB table for Terraform remote state.
- Your current public IP address in CIDR format, for example `203.0.113.10/32`.

## Backend Setup

Create a backend file from the example:

```bash
cp backend.hcl.example backend.hcl
```

Update `backend.hcl` with your S3 bucket, DynamoDB table, region, and state key.

Then initialize Terraform:

```bash
terraform init -backend-config=backend.hcl
```

For CI checks or local syntax validation without the remote backend:

```bash
terraform init -backend=false
```

## Variables

Create a local variables file:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Update these values before running a plan:

- `allowed_ssh_cidr`
- `ami_id`
- `key_name`
- `aws_region`
- subnet CIDRs and availability zones if you want a different network layout

`terraform.tfvars` is ignored by Git so local values are not committed.

## Usage

Format and validate:

```bash
terraform fmt -recursive
terraform validate
```

Preview changes:

```bash
terraform plan
```

Apply:

```bash
terraform apply
```

Destroy when finished:

```bash
terraform destroy
```

## Validation

The `screenshots/` folder contains a record of the deployment steps, including:

- S3 backend bucket.
- DynamoDB lock table.
- Terraform init and validate.
- VPC, subnets, route tables, NAT Gateway, and security groups.
- EC2 instances.
- Terraform outputs.
- SSH access through the bastion host.
- Nginx response from the private instance.

## Notes

- The private EC2 instance does not have a public IP.
- SSH access to the bastion is controlled by `allowed_ssh_cidr`.
- The private instance accepts SSH and HTTP only from the bastion security group.
- EC2 metadata options require IMDSv2.
- NAT Gateway can create ongoing cost, so destroy the environment when testing is complete.

## Author

Folakemi Oladipupo

GitHub: [folakemi-dev](https://github.com/folakemi-dev)

LinkedIn: [folakemioladipupo](https://www.linkedin.com/in/folakemioladipupo/)
