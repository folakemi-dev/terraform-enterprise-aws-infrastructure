variable "project_name" {
  description = "Name prefix used for EC2 resources."
  type        = string
}

variable "ami_id" {
  description = "AMI ID used for EC2 instances."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
}

variable "key_name" {
  description = "Existing EC2 key pair name."
  type        = string
}

variable "public_subnet_id" {
  description = "Public subnet ID for the bastion host."
  type        = string
}

variable "private_subnet_id" {
  description = "Private subnet ID for the application server."
  type        = string
}

variable "bastion_sg_id" {
  description = "Security group ID attached to the bastion host."
  type        = string
}

variable "app_sg_id" {
  description = "Security group ID attached to the private application server."
  type        = string
}

variable "tags" {
  description = "Common tags applied to EC2 resources."
  type        = map(string)
  default     = {}
}
