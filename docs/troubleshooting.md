# Troubleshooting

## Terraform Init

If `terraform init` fails, check:

- `backend.hcl` exists.
- The S3 bucket exists.
- The DynamoDB lock table exists.
- The backend region is correct.
- Your AWS credentials can access the backend resources.

To reconfigure the backend:

```bash
terraform init -backend-config=backend.hcl -reconfigure
```

## Terraform Validate

Run:

```bash
terraform fmt -recursive
terraform validate
```

Check that required values exist in `terraform.tfvars`.

## Terraform Plan

Common issues:

- The AMI does not exist in the selected region.
- The EC2 key pair name is wrong.
- `allowed_ssh_cidr` is not valid CIDR notation.
- The AWS user does not have permission to create VPC, EC2, NAT Gateway, or security group resources.

## SSH To Bastion

Check:

- The bastion instance is running.
- The bastion has a public IP.
- Your current public IP matches `allowed_ssh_cidr`.
- You are using the private key for the EC2 key pair.

Example:

```bash
ssh -i path/to/key.pem ec2-user@BASTION_PUBLIC_IP
```

## Private Instance Validation

From the bastion host:

```bash
curl http://PRIVATE_APP_IP
```

If this fails, check:

- The private instance is running.
- Nginx installed successfully from user data.
- The private security group allows HTTP from the bastion security group.
- The private subnet has outbound access through the NAT Gateway.
