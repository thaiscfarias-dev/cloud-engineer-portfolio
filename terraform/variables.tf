variable "aws_region" {
  description = "Região AWS onde o bucket S3 será criado."
  type        = string
  default     = "sa-east-1"
}

variable "project_name" {
  description = "Prefixo usado para nomear os recursos do projeto."
  type        = string
  default     = "thais-cloud-portfolio"
}

variable "environment" {
  description = "Ambiente identificado nas tags dos recursos."
  type        = string
  default     = "production"
}
