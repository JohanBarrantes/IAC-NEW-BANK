output "cloudfront_domain" {
  value = module.cloudfront.cloudfront_domain
}

output "api_url" {
  value = module.apigateway.http_api_endpoint
}

output "api_endpoint" {
  value = module.apigateway.http_api_endpoint
}

output "lambda_artifacts_bucket" {
  value = module.lambda_artifacts.bucket_id
}

output "dynamodb_table" {
  value = module.dynamodb.table_name
}

output "lambda_core_name" {
  value = module.lambda.core_name
}

output "lambda_customer_name" {
  value = module.lambda.customer_name
}

output "apigateway_rest_name" {
  value = module.apigateway.rest_api_name
}

output "apigateway_rest_id" {
  value = module.apigateway.rest_api_id
}
