###############################################################################
# modules/infra/main.tf
# Orquesta todos los módulos del proyecto
###############################################################################

############################
# IAM
############################
module "iam" {
  source = "../iam"

  project = var.project
  env     = var.env
  lambda_artifacts_bucket = var.lambda_artifacts_bucket

}

############################
# Frontend S3
############################
module "frontend" {
  source = "../frontend/s3-frotend"

  bucket_name = "${var.project}-frontend-${var.env}"
  index_document = "index.html"
  error_document = "index.html"
  tags = {
    Project = var.project
    Env     = var.env
  }
}

############################
# CloudFront (usa el website endpoint del bucket)
############################
module "cloudfront" {
  source = "../../modules/cloudfront"

  name = "${var.project}-${var.env}-cdn"

  s3_bucket_id                   = module.frontend.bucket_id
  s3_bucket_regional_domain_name = module.frontend.bucket_regional_domain_name

  tags = {
    Project = var.project
    Env     = var.env
  }
}


############################
# Lambda artifacts bucket (para almacenar ZIPs)
############################
module "lambda_artifacts" {
  source = "../backend/core"

  project = var.project
  env     = var.env
  bucket_name = var.lambda_artifacts_bucket
  tags = {
    Project = var.project
    Env     = var.env
  }
}

############################
# DynamoDB
############################
module "dynamodb" {
  source = "../backend/dynamodb"

  table_name = "${var.project}-customers-${var.env}"
  hash_key   = "customerId"
  tags = {
    Project = var.project
    Env     = var.env
  }
  global_secondary_indexes = [
  {
    name            = "email-index"
    hash_key        = "email"
    projection_type = "ALL"
    read_capacity   = 5
    write_capacity  = 5
  }
]

}

############################
# Lambdas (core + customer)
# El módulo lambda devolverá los ARNs y nombres para usar en APIGW
############################
module "lambda" {
  source = "../backend/lambda"

  project = var.project
  env     = var.env

  lambda_artifacts_bucket = var.lambda_artifacts_bucket
  core_s3_key     = "core/latest.zip"
  customer_s3_key = "customer/latest.zip"

  dynamodb_table_name = module.dynamodb.table_name

  role_arn = module.iam.lambda_role_arn
  tags = {
    Project = var.project
    Env     = var.env
  }
}

############################
# API Gateway (HTTP API) integrando las 2 lambdas
############################
module "apigateway" {
  source = "../backend/apigateway"

  name = "${var.project}-api-${var.env}"
  region = "us-east-1" 

  customer_lambda_arn = module.lambda.customer_arn
  core_lambda_arn     = module.lambda.core_arn

  customer_lambda_name = module.lambda.customer_name
  core_lambda_name     = module.lambda.core_name
  access_log_arn = module.cloudwatch.api_gw_log_group_arn

}

module "cloudwatch" {
  source = "../../modules/backend/cloudwatch"

  project             = var.project
  env                 = var.env
  core_lambda_name     = module.lambda.core_name
  customer_lambda_name = module.lambda.customer_name
  api_gateway_name     = module.apigateway.api_endpoint
  retention_days       = 30
}