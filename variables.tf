variable "aws_region" {
  type = string
}

variable "vpc_name" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "azs" {
  type = list(string)
}

variable "public_subnets" {
  type = list(string)
}

variable "ecr_repository_name" {
  type = string
}

variable "image_tag" {
  type = string
}

variable "allowed_cidr_blocks" {
  type = list(string)
}
