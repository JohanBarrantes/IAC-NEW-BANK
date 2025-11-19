resource "aws_cloudwatch_log_group" "lambda_core" {
  name              = "/aws/lambda/${var.core_lambda_name}"
  retention_in_days = var.retention_days
}

resource "aws_cloudwatch_log_group" "lambda_customer" {
  name              = "/aws/lambda/${var.customer_lambda_name}"
  retention_in_days = var.retention_days
}

resource "aws_cloudwatch_log_group" "api_gateway" {
name                = "/aws/apigateway/${var.project}-api-${var.env}"
retention_in_days = var.retention_days
}

output "api_gw_log_group_arn" {
  value = aws_cloudwatch_log_group.api_gateway.arn
}
