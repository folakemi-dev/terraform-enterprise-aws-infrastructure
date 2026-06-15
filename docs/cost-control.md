# Cost Control

## Resources Created

* VPC
* Subnets
* NAT Gateway
* Internet Gateway
* Route Tables
* Security Groups
* EC2 Instances

## Resources Retained

* S3 Backend Bucket
* DynamoDB Lock Table

## Cleanup

Infrastructure resources were removed using:

```bash
terraform destroy
```

AWS Console verification confirmed removal of compute and networking resources.

## Key Lesson

Infrastructure should always be destroyed after testing to prevent unnecessary cloud costs while preserving shared backend resources for future deployments.
