
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_security_group" "ansible_target_sg" {
  name        = "project-2-ansible-target-sg"
  description = "Security group for Project 2 Ansible target"
  vpc_id      = "vpc-0214b3c24250f7bb3"

  ingress {
    description     = "SSH from Ansible control server"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = ["sg-0ba57870f2c9979e2"]
  }

  ingress {
    description     = "Application access from Ansible control server"
    from_port       = 5000
    to_port         = 5000
    protocol        = "tcp"
    security_groups = ["sg-0ba57870f2c9979e2"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "Project-2-Ansible-Target-SG"
    Project = "Cloud-DevOps-Portfolio"
  }
}

resource "aws_instance" "ansible_target" {
  ami                         = "ami-064e9f551eeaee19a"
  instance_type               = "t3.micro"
  key_name                    = "project2-ansible-key"
  subnet_id                   = "subnet-04ba436b7fc09182d"
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.cloudwatch.name

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
  vpc_security_group_ids = [
    aws_security_group.ansible_target_sg.id
  ]

  tags = {
    Name    = "Project-2-Ansible-Target"
    Project = "Cloud-DevOps-Portfolio"
  }
}

output "ansible_target_public_ip" {
  value = aws_instance.ansible_target.public_ip
}

