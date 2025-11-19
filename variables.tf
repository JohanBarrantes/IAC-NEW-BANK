variable "project" { type = string }
variable "env" { type = string }
variable "lambda_artifacts_bucket" { type = string }
variable "aws_region" { 
    type = string 
    default = "us-east-1" 
}
