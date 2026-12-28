
# EC2 instance ID
output "instance_id" {
  description = "ID of the deployment EC2 instance"
  value       = aws_instance.deployment_server.id
}

# EC2 public IP
output "public_ip" {
  description = "Public IP address of the deployment server"
  value       = aws_instance.deployment_server.public_ip
}

# EC2 public DNS
output "public_dns" {
  description = "Public DNS of the deployment server"
  value       = aws_instance.deployment_server.public_dns
}

# Website URL
output "website_url" {
  description = "URL to access the application"
  value       = "http://${aws_instance.deployment_server.public_ip}"
}
