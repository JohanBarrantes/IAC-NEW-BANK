# modules/backend/apigateway/outputs.tf

# Endpoint de la HTTP API (v2)
output "http_api_endpoint" {
  value = aws_apigatewayv2_api.http_api.api_endpoint
}

# Nombre del REST API (v1)
output "rest_api_name" {
  value = aws_apigatewayv2_api.http_api.name
}

output "rest_api_id" {
  value = aws_apigatewayv2_api.http_api.id
}

