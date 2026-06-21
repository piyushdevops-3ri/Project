output "ec2_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.zomato.public_ip
}

output "jenkins_url" {
  description = "Jenkins URL"
  value       = "http://${aws_instance.zomato.public_ip}:8080"
}

output "sonarqube_url" {
  description = "SonarQube URL"
  value       = "http://${aws_instance.zomato.public_ip}:9000"
}

output "app_url" {
  description = "Zomato App URL"
  value       = "http://${aws_instance.zomato.public_ip}:3000"
}
