resource "aws_dynamodb_table" "table" {
  name         = var.table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = var.hash_key

  attribute {
    name = var.hash_key
    type = "S"
  }
  dynamic "attribute" {
    for_each = var.global_secondary_indexes
    content {
      name = attribute.value.hash_key
      type = "S"
    }
  }

  dynamic "global_secondary_index" {
    for_each = var.global_secondary_indexes
    content {
      name               = global_secondary_index.value.name
      hash_key           = global_secondary_index.value.hash_key
      projection_type    = global_secondary_index.value.projection_type
    }
  }
  tags = var.tags
}

resource "aws_dynamodb_table" "table-list-product" {
  name         = "list-product"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "productName"

  attribute {
    name = "productName"
    type = "S"
  }
  tags = var.tags
}

resource "aws_dynamodb_table" "table-product-client" {
  name         = "product-client"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "customerId"
  range_key    = "id" 
  attribute {
    name = "customerId"
    type = "S"
  }
    attribute {
    name = "id"
    type = "S"
  }
  tags = var.tags
}

output "table_name" {
  value = aws_dynamodb_table.table.name
}

output "table_arn" {
  value = aws_dynamodb_table.table.arn
}
