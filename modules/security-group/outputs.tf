output "bastion_sg_id" {
  description = "ID of the bastion security group."
  value       = aws_security_group.bastion_sg.id
}

output "app_sg_id" {
  description = "ID of the private application security group."
  value       = aws_security_group.app_sg.id
}
