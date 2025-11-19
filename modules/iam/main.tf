resource "aws_iam_role" "lambda_role" {
  name = "${var.project}-lambda-role-${var.env}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "sts:AssumeRole"
        Effect   = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

locals {
  dynamodb_arns_filtered = [
  "arn:aws:dynamodb:us-east-1:241533133601:table/newbank-customers-dev",
  "arn:aws:dynamodb:us-east-1:241533133601:table/list-product",
  "arn:aws:dynamodb:us-east-1:241533133601:table/product-client",
  "arn:aws:dynamodb:us-east-1:241533133601:table/newbank-customers-dev/index/email-index"
]
  s3_arns_filtered       = [for arn in var.s3_arns : arn if arn != ""]
}

resource "aws_iam_role_policy" "lambda_policy" {
  name = "${var.project}-lambda-pol-${var.env}"
  role = aws_iam_role.lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17"
   Statement = concat(
  [
    {
      Effect = "Allow"
      Action = [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents",
        "dynamodb:GetItem",
        "dynamodb:PutItem",
        "dynamodb:UpdateItem",
        "dynamodb:Query",
        "dynamodb:Scan"
      ]
      Resource = "arn:aws:logs:*:*:*"
    },
    {
      Effect = "Allow"
      Action = [
        "dynamodb:PutItem",
        "dynamodb:GetItem",
        "dynamodb:Query",
        "dynamodb:UpdateItem",
        "dynamodb:DeleteItem",
        "dynamodb:Scan"
      ]
      Resource = local.dynamodb_arns_filtered
    }
  ],
  local.s3_arns_filtered != [] ? [
    {
      Effect = "Allow"
      Action = [
        "s3:GetObject",
        "s3:PutObject"
      ]
      Resource = local.s3_arns_filtered
    }
  ] : []
)

  })
}
