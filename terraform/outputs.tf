output "ec2_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.zomato_ec2.public_ip
}

output "app_url" {
  description = "URL to access Zomato Clone"
  value       = "http://${aws_instance.zomato_ec2.public_ip}:3000"
}

output "ssh_command" {
  description = "SSH command to connect to EC2"
  value       = "ssh -i ${var.key_name}.pem ubuntu@${aws_instance.zomato_ec2.public_ip}"
}
