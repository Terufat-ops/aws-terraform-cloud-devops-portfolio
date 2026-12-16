terraform {
  backend "s3" {
    bucket       = "teru-aws-terraform-state-2026"
    key          = "portfolio/root/terraform.tfstate"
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
  region = var.aws_region
}

# Find the latest Ubuntu 24.04 image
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

# Preserve existing networking resources
moved {
  from = aws_vpc.portfolio_vpc
  to   = module.networking.aws_vpc.portfolio_vpc
}

moved {
  from = aws_subnet.public_subnet
  to   = module.networking.aws_subnet.public_subnet
}

moved {
  from = aws_internet_gateway.igw
  to   = module.networking.aws_internet_gateway.igw
}

moved {
  from = aws_route_table.public_rt
  to   = module.networking.aws_route_table.public_rt
}

moved {
  from = aws_route_table_association.public_assoc
  to   = module.networking.aws_route_table_association.public_assoc
}

moved {
  from = aws_security_group.web_sg
  to   = module.networking.aws_security_group.web_sg
}

# Preserve existing EC2 resource
moved {
  from = aws_instance.web
  to   = module.webserver.aws_instance.web
}

# Networking module
module "networking" {
  source             = "./modules/networking"
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  project_name       = var.project_name
}

# Webserver module
module "webserver" {
  source                = "./modules/webserver"
  ami_id                = data.aws_ami.ubuntu.id
  instance_type         = var.instance_type
  public_subnet_id      = module.networking.public_subnet_id
  web_security_group_id = module.networking.web_security_group_id
}

# Outputs
output "web_server_public_ip" {
  value = module.webserver.web_server_public_ip
}

output "website_url" {
  value = "http://${module.webserver.web_server_public_ip}"
}
