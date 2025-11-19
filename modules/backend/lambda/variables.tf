variable "project" {}
variable "env" {}
variable "lambda_artifacts_bucket" {}
variable "core_s3_key" {}
variable "customer_s3_key" {}
variable "dynamodb_table_name" {}
variable "role_arn" {}
variable "handler_core" { default = "dist/handler.handler" }
variable "handler_customer" { default = "dist/handler.handler" }
variable "runtime" { default = "nodejs18.x" }
variable "tags" { 
  type    = map(string) 
  default = {} 
}