data "aws_caller_identity" "current" {}
resource "aws_apigatewayv2_api" "http_api" {
  name          = var.name
  protocol_type = "HTTP"
  cors_configuration {
  allow_origins = ["*"]
  allow_methods = ["GET", "POST", "OPTIONS"]
  allow_headers = ["Content-Type", "Authorization"]
  expose_headers = ["Content-Length"]
  max_age = 86400
  }
}

# Integración Lambdas
resource "aws_apigatewayv2_integration" "registrationUser" {
  api_id                 = aws_apigatewayv2_api.http_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = var.customer_lambda_arn
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_integration" "sessionUser" {
  api_id                 = aws_apigatewayv2_api.http_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = var.customer_lambda_arn
  payload_format_version = "2.0"
}
resource "aws_apigatewayv2_integration" "product" {
  api_id                 = aws_apigatewayv2_api.http_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = var.core_lambda_arn
  payload_format_version = "2.0"
}
resource "aws_apigatewayv2_integration" "createProduct" {
  api_id                 = aws_apigatewayv2_api.http_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = var.core_lambda_arn
  payload_format_version = "2.0"
}
resource "aws_apigatewayv2_integration" "getProductbyClient" {
  api_id                 = aws_apigatewayv2_api.http_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = var.core_lambda_arn
  payload_format_version = "2.0"
}


# Rutas
resource "aws_apigatewayv2_route" "registrationUser" {
  api_id    = aws_apigatewayv2_api.http_api.id
  route_key = "POST /registrationUser"
  target    = "integrations/${aws_apigatewayv2_integration.registrationUser.id}"
}

resource "aws_apigatewayv2_route" "sessionUser" {
  api_id    = aws_apigatewayv2_api.http_api.id
  route_key = "POST /sessionUser"
  target    = "integrations/${aws_apigatewayv2_integration.sessionUser.id}"
}


resource "aws_apigatewayv2_route" "product" {
  api_id    = aws_apigatewayv2_api.http_api.id
  route_key = "GET /product"
  target    = "integrations/${aws_apigatewayv2_integration.product.id}"
}

resource "aws_apigatewayv2_route" "createProduct" {
  api_id    = aws_apigatewayv2_api.http_api.id
  route_key = "POST /createProduct"
  target    = "integrations/${aws_apigatewayv2_integration.createProduct.id}"
}

resource "aws_apigatewayv2_route" "getProductbyClient" {
  api_id    = aws_apigatewayv2_api.http_api.id
  route_key = "POST /getProductbyClient"
  target    = "integrations/${aws_apigatewayv2_integration.getProductbyClient.id}"
}

# Stage
resource "aws_apigatewayv2_stage" "default" {
  api_id      = aws_apigatewayv2_api.http_api.id
  name        = "$default"
  auto_deploy = true
  access_log_settings {
    destination_arn = var.access_log_arn

    format = jsonencode({
      requestId      = "$context.requestId",
      httpMethod     = "$context.httpMethod",
      routeKey       = "$context.routeKey",
      status         = "$context.status",
      protocol       = "$context.protocol",
      responseLength = "$context.responseLength"
    })
  }
}

# Permisos Lambda
resource "aws_lambda_permission" "allow_registrationUser" {
  statement_id  = "AllowExecutionFromAPIGatewayRegistrationUser"
  action        = "lambda:InvokeFunction"
  function_name = var.customer_lambda_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "arn:aws:execute-api:${var.region}:${data.aws_caller_identity.current.account_id}:${aws_apigatewayv2_api.http_api.id}/*/POST/registrationUser"
}
resource "aws_lambda_permission" "allow_sessionUser" {
  statement_id  = "AllowExecutionFromAPIGatewaysessionUser"
  action        = "lambda:InvokeFunction"
  function_name = var.customer_lambda_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "arn:aws:execute-api:${var.region}:${data.aws_caller_identity.current.account_id}:${aws_apigatewayv2_api.http_api.id}/*/POST/sessionUser"
}

resource "aws_lambda_permission" "allow_core" {
  statement_id  = "AllowExecutionFromAPIGatewayCore"
  action        = "lambda:InvokeFunction"
  function_name = var.core_lambda_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "arn:aws:execute-api:${var.region}:${data.aws_caller_identity.current.account_id}:${aws_apigatewayv2_api.http_api.id}/*/GET/product"
}
resource "aws_lambda_permission" "allow_createProduct" {
  statement_id  = "AllowExecutionFromAPIGatewayCreateProduct"
  action        = "lambda:InvokeFunction"
  function_name = var.core_lambda_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "arn:aws:execute-api:${var.region}:${data.aws_caller_identity.current.account_id}:${aws_apigatewayv2_api.http_api.id}/*/POST/createProduct"
}
resource "aws_lambda_permission" "allow_getProductbyClient" {
  statement_id  = "AllowExecutionFromAPIGatewaygetProductbyClient"
  action        = "lambda:InvokeFunction"
  function_name = var.core_lambda_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "arn:aws:execute-api:${var.region}:${data.aws_caller_identity.current.account_id}:${aws_apigatewayv2_api.http_api.id}/*/POST/getProductbyClient"
}

# Outputs
output "api_endpoint" {
  value = aws_apigatewayv2_api.http_api.api_endpoint
}
