aws_region          = "us-east-2"
vpc_name            = "fastapi-vpc"
vpc_cidr            = "10.0.0.0/16"
azs                 = ["us-east-2a", "us-east-2b"]
public_subnets      = ["10.0.1.0/24", "10.0.2.0/24"]
ecr_repository_name = "fastapi"
image_tag           = "v1.0.0"
allowed_cidr_blocks = ["179.7.2.99/32"]
