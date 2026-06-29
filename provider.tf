
# Configure the AWS Provider

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
        tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region     = "us-east-1"
}

# EC2 Instance in Private Subnet
resource "aws_instance" "private_instance" {
  ami                    = "ami-0c02fb55956c7d316"  # Ubuntu 24.04 LTS
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private_1.id
  vpc_security_group_ids = [aws_security_group.private_instance.id]
  # key_name               = aws_key_pair.hello.key_name

  tags = {
    Name = "private-instance"
  }
}

# # Generate Key Pair
# resource "tls_private_key" "hello" {
#   algorithm = "RSA"
#   rsa_bits  = 4096
# }

# # Save private key to Desktop
# resource "local_file" "hello_key" {
#   filename        = "~/Desktop/hello.pem"
#   content         = tls_private_key.hello.private_key_pem
#   file_permission = "0600"
# }

# resource "aws_key_pair" "hello" {
#   key_name   = "hello"
#   public_key = tls_private_key.hello.public_key_openssh
# }

