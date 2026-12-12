terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# 1. Módulo externo oficial VPC
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.16.0"

  name = var.vpc_name
  cidr = var.vpc_cidr

  azs             = var.azs
  public_subnets  = var.public_subnets
  private_subnets = []

  enable_nat_gateway     = false
  single_nat_gateway     = false
  enable_dns_hostnames   = true
  enable_dns_support     = true
  map_public_ip_on_launch = true
}

# 2. Módulo propio ECR
module "ecr" {
  source = "./modules/ecr"

  repository_name      = var.ecr_repository_name
  image_tag_mutability = "IMMUTABLE"
}

# 3. Módulo propio ECS (consume outputs de VPC y ECR sin hardcodear IDs)
module "ecs" {
  source = "./modules/ecs"

  project_name        = "fastapi"
  aws_region          = var.aws_region
  vpc_id              = module.vpc.vpc_id
  subnet_ids          = module.vpc.public_subnets
  container_image     = "${module.ecr.repository_url}:${var.image_tag}"
  container_port      = 8000
  cpu                 = 256
  memory              = 512
  desired_count       = 1
  allowed_cidr_blocks = var.allowed_cidr_blocks
}
