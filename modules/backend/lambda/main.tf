# ----------------------------
# Lambda Core
# ----------------------------
resource "aws_lambda_function" "core" {
  function_name = "${var.project}-core-${var.env}"
  role          = var.role_arn
  handler       = var.handler_core       # punto de entrada de tu código, ej: dist/handler.main
  runtime       = var.runtime            # ej: nodejs18.x
  timeout = 60
  # Código en S3
  s3_bucket = var.lambda_artifacts_bucket
  s3_key    = var.core_s3_key           # Ej: "core.zip"

  publish = true                         # Publica una versión nueva automáticamente

  environment {
    variables = {
      DDB_TABLE = var.dynamodb_table_name
    }
  }

  tags = var.tags
}

resource "aws_lambda_alias" "core_alias" {
  name             = var.env
  function_name    = aws_lambda_function.core.function_name
  function_version = aws_lambda_function.core.version
}

# ----------------------------
# Lambda Customer
# ----------------------------
resource "aws_lambda_function" "customer" {
  function_name = "${var.project}-customer-${var.env}"
  role          = var.role_arn
  handler       = var.handler_customer  
  runtime       = var.runtime
  timeout = 60
  # Código en S3
  s3_bucket = var.lambda_artifacts_bucket
  s3_key    = var.customer_s3_key

  publish = true

  environment {
    variables = {
      DDB_TABLE = var.dynamodb_table_name
    }
  }

  tags = var.tags
}

resource "aws_lambda_alias" "customer_alias" {
  name             = var.env
  function_name    = aws_lambda_function.customer.function_name
  function_version = aws_lambda_function.customer.version
}

# ----------------------------
# Outputs
# ----------------------------
output "core_name" {
  value = aws_lambda_function.core.function_name
}

output "customer_name" {
  value = aws_lambda_function.customer.function_name
}

output "core_arn" {
  value = aws_lambda_function.core.arn
}

output "customer_arn" {
  value = aws_lambda_function.customer.arn
}
