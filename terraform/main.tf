provider "aws" {
  region = var.region
}

# Security Group - Allow SSH and port 3000
resource "aws_security_group" "zomato_sg" {
  name        = "zomato-sg"
  description = "Security group for Zomato Clone app"

  # SSH access
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # App port
  ingress {
    description = "Zomato App"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outbound
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "zomato-sg"
  }
}

# EC2 Instance
resource "aws_instance" "zomato_ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.zomato_sg.id]
  user_data              = file("userdata.sh")

  # Enough storage for node_modules
  root_block_device {
    volume_size = 15
    volume_type = "gp2"
  }

  tags = {
    Name    = "Zomato-Clone-Server"
    Project = "Zomato-Clone"
  }
}
