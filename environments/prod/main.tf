terraform {
  backend "s3" {
    bucket       = "teru-aws-terraform-state-2026"
    key          = "portfolio/prod/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }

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

module "networking" {
  source             = "../../modules/networking"
  vpc_cidr           = "10.2.0.0/16"
  public_subnet_cidr = "10.2.1.0/24"
  project_name       = "AWS-Portfolio-Prod"
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

module "webserver" {
  source                = "../../modules/webserver"
  ami_id                = data.aws_ami.ubuntu.id
  instance_type         = "t3.micro"
  public_subnet_id      = module.networking.public_subnet_id
  web_security_group_id = module.networking.web_security_group_id
}

output "website_url" {
  value = "http://${module.webserver.web_server_public_ip}"
}
