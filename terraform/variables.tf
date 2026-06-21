variable "region" {
  description = "AWS region"
  default     = "ap-south-1"
}

variable "ami_id" {
  description = "Ubuntu 22.04 AMI for ap-south-1"
  default     = "ami-0f58b397bc5c1f2e8"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t2.micro"
}

variable "github_repo" {
  description = "GitHub repo URL for Zomato Clone"
  default     = "https://github.com/piyushdevops-3ri/Project.git"
}
