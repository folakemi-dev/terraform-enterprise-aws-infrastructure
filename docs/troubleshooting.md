# Common Troubleshooting

## Terraform Init Fails

Verify:

* AWS Credentials
* S3 Backend
* DynamoDB Table
* AWS Region

## Terraform Validation Errors

Run:

```bash
terraform fmt -recursive

terraform validate
```

## Terraform Plan Issues

Verify:

* Variables
* Module References
* Resource Dependencies

## SSH Connection Issues

Check:

* Key Pair
* Security Groups
* Public IP
* Bastion Host Status

## Terraform Destroy Issues

Verify:

* NAT Gateway
* Elastic IP
* Network Interfaces
* Route Tables
* Remaining Dependencies
