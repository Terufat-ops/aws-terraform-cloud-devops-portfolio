terraform {
  backend "s3" {
    bucket       = "teru-aws-terraform-state-2026"
    key          = "portfolio/project-2/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }
}
