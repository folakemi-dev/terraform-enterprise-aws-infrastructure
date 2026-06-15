# Cost Control

This project creates AWS resources that may generate cost.

## Resources To Watch

- NAT Gateway.
- Elastic IP for the NAT Gateway.
- EC2 instances.
- EBS volumes.
- S3 backend bucket.
- DynamoDB lock table.

The NAT Gateway is usually the main cost item in a short test environment.

## Cleanup

Destroy the stack after testing:

```bash
terraform destroy
```

After destroy, confirm these resources are gone:

- EC2 instances.
- NAT Gateway.
- Elastic IP.
- Route tables created for the project.
- Security groups created for the project.

The S3 backend bucket and DynamoDB lock table may be kept if they are reused by future Terraform runs.
