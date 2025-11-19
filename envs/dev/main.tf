terraform {
  required_version = ">= 1.5"
}
locals {
  tags = {
    Project = var.project
    Env     = var.env
  }
}
module "infra" {
  source = "../../modules/infra"
  project                  = var.project
  env                      = var.env
  lambda_artifacts_bucket  = var.lambda_artifacts_bucket
  aws_region               = var.aws_region
  tags                     = local.tags

}

# Carga las variables definidas en terraform.tfvars
variable "project" {}
variable "env" {}
variable "lambda_artifacts_bucket" {}
variable "aws_region" {}
variable "tags" {}



