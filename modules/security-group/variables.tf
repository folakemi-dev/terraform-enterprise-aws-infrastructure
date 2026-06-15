variable "project_name" {
  description = "Name prefix used for security group resources."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where security groups are created."
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Trusted CIDR allowed to SSH into the bastion host."
  type        = string

  validation {
    condition     = can(cidrhost(var.allowed_ssh_cidr, 0))
    error_message = "allowed_ssh_cidr must be valid CIDR notation."
  }
}

variable "tags" {
  description = "Common tags applied to security group resources."
  type        = map(string)
  default     = {}
}
