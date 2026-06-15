variable "project_name" {
  description = "Name prefix used for resources created by this project."
  type        = string
  default     = "enterprise-devops"
}

variable "environment" {
  description = "Deployment environment label used for tagging."
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region where resources are deployed."
  type        = string
  default     = "us-east-2"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr must be valid CIDR notation."
  }
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]

  validation {
    condition     = alltrue([for cidr in var.public_subnet_cidrs : can(cidrhost(cidr, 0))])
    error_message = "All public_subnet_cidrs values must be valid CIDR notation."
  }
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]

  validation {
    condition     = alltrue([for cidr in var.private_subnet_cidrs : can(cidrhost(cidr, 0))])
    error_message = "All private_subnet_cidrs values must be valid CIDR notation."
  }
}

variable "availability_zones" {
  description = "Availability zones used for public and private subnets."
  type        = list(string)
  default     = ["us-east-2a", "us-east-2b"]

  validation {
    condition     = length(var.availability_zones) > 0
    error_message = "Provide at least one availability zone."
  }
}

variable "allowed_ssh_cidr" {
  description = "Trusted CIDR allowed to SSH into the bastion host. Use your own public IP with /32."
  type        = string

  validation {
    condition     = can(cidrhost(var.allowed_ssh_cidr, 0))
    error_message = "allowed_ssh_cidr must be valid CIDR notation, for example 203.0.113.10/32."
  }
}

variable "ami_id" {
  description = "Amazon Linux compatible AMI ID used for the bastion and private application instances. User data uses dnf."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the bastion and application server."
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name used for SSH access."
  type        = string
}

variable "common_tags" {
  description = "Additional tags applied to all supported resources."
  type        = map(string)
  default = {
    Owner = "Folakemi Oladipupo"
  }
}
