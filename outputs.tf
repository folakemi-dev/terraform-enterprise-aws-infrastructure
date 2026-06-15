output "vpc_id" {
  description = "ID of the provisioned VPC."
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets used by internet-facing resources."
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the private subnets used by internal application resources."
  value       = module.vpc.private_subnet_ids
}

output "bastion_public_ip" {
  description = "Public IP address of the bastion host."
  value       = module.ec2.bastion_public_ip
}

output "app_private_ip" {
  description = "Private IP address of the application server."
  value       = module.ec2.app_private_ip
}
