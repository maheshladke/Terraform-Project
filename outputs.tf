output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.web.public_ip
}

output "website_url" {
  description = "Website URL for the EC2 instance"
  value       = "http://${aws_instance.web.public_ip}"
}

output "ssh_command" {
  description = "Example SSH command for the EC2 instance"
  value = var.key_name != "" ? "ssh -i ~/.ssh/${var.key_name}.pem ec2-user@${aws_instance.web.public_ip}" : "Set key_name in terraform.tfvars to your AWS key pair name before SSHing to ${aws_instance.web.public_ip}"
}

output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}
