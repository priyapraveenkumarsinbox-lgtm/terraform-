module "networking" {
  source = "./modules/networking"

  vpc_cidr             = var.vpc_cidr
  public_subnet_1_cidr = var.public_subnet_1_cidr
  public_subnet_2_cidr = var.public_subnet_2_cidr
  aws_region           = var.aws_region
  environment          = var.environment
}
terraform {
  backend "s3" {
    bucket       = "project3-tf-state-393036064928"
    key          = "project3/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
  required_version = ">= 1.5.0"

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
module "compute" {
  source = "./modules/compute"

  environment           = var.environment
  vpc_id                = module.networking.vpc_id
  subnet_id             = module.networking.public_subnet_1_id
  ami_id                = var.ami_id
  instance_type         = var.instance_type
  ssh_cidr              = var.ssh_cidr
  instance_profile_name = var.instance_profile_name
}
