variable "repository_name" {
  description = "Nombre del repositorio ECR"
  type        = string
}

variable "image_tag_mutability" {
  description = "Mutabilidad de etiquetas (IMMUTABLE o MUTABLE)"
  type        = string
  default     = "IMMUTABLE"
}
