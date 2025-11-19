variable "project" {}
variable "env" {}
variable "core_lambda_name" {}
variable "customer_lambda_name" {}
variable "api_gateway_name" {}
variable "retention_days" {
  default = 14
}
