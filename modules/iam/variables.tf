variable "project" {}
variable "env" {}
variable "dynamodb_arns" { 
    type = list(string) 
    default = [] 
}
variable "s3_arns" { 
    type = list(string) 
    default = [] 
}
variable "lambda_artifacts_bucket" {
  type        = string
  description = "Nombre del bucket S3 donde se almacenan los artefactos Lambda (para GitHub Actions)"
}
