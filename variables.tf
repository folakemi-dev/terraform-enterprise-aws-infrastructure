variable "project_name" {
  description = "Name prefix used for AWS resource names and tags."
  type        = string
  default     = "enterprise-devops"
}

variable "aws_region" {
  description = "AWS region where resources are deployed."
  type        = string
  default     = "us-east-2"
}

variable "vpc_cidr" {
  description = "CIDR block for the project VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "availability_zones" {
  description = "Availability zones used by the public and private subnets."
  type        = list(string)
  default     = ["us-east-2a", "us-east-2b"]
}

variable "ssh_allowed_cidr" {
  description = "Trusted CIDR allowed to SSH into the bastion host."
  type        = string
}

variable "ami_id" {
  description = "AMI ID used for the bastion and private application server."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type used for the bastion and private application server."
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name used for SSH access."
  type        = string
}
