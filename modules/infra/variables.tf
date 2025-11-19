variable "project" {
  type = string
}

variable "env" {
  type = string
}

variable "lambda_artifacts_bucket" {
  type = string
}
variable "aws_region" { 
    type = string 
    default = "us-east-1" 
}
variable "tags" {
  type = map(string)
  default = {}
}
variable "global_secondary_indexes" {
  type    = list(any)
  default = []
}
