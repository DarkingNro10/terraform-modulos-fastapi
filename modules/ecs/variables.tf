variable "project_name" {
  type    = string
  default = "fastapi"
}

variable "aws_region" {
  type = string
}

variable "vpc_id" {
  description = "ID de la VPC proveniente del modulo externo VPC"
  type        = string
}

variable "subnet_ids" {
  description = "Subredes publicas provenientes del modulo externo VPC"
  type        = list(string)
}

variable "container_image" {
  description = "URI completa de la imagen en ECR (repository_url:tag)"
  type        = string
}

variable "container_port" {
  type    = number
  default = 8000
}

variable "cpu" {
  type    = number
  default = 256
}

variable "memory" {
  type    = number
  default = 512
}

variable "desired_count" {
  type    = number
  default = 1
}

variable "allowed_cidr_blocks" {
  description = "CIDRs autorizados para acceder al puerto 8000"
  type        = list(string)
}
