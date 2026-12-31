output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet."
  value       = aws_subnet.public.id
}

output "security_group_id" {
  description = "ID of the application security group."
  value       = aws_security_group.app.id
}

output "instance_id" {
  description = "ID of the EC2 application server."
  value       = aws_instance.app.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 application server."
  value       = aws_instance.app.public_ip
}

output "instance_public_dns" {
  description = "Public DNS name of the EC2 application server."
  value       = aws_instance.app.public_dns
}

output "ssh_command" {
  description = "SSH command for the application server. Adjust the key path if needed."
  value       = "ssh -i ~/.ssh/${var.key_name}.pem ubuntu@${aws_instance.app.public_ip}"
}
