provider "aws" {
  region = "ap-southeast-3"
}

# Security Group untuk SSH
resource "aws_security_group" "allow_ssh" {
  name        = "allow_ssh"
  description = "Allow SSH inbound traffic"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"

    # untuk testing dulu
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"

    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_ssh"
  }
}

# EC2 Instance
resource "aws_instance" "my_server" {
  ami           = "ami-07e452a5bd506739f"
  instance_type = "t3.micro"

  # nama key pair di AWS
  key_name = "terraformec2"

  vpc_security_group_ids = [
    aws_security_group.allow_ssh.id
  ]

  tags = {
    Name = "Terraform-Server"
  }
}

# Output Public IP
output "public_ip" {
  value = aws_instance.my_server.public_ip
}
