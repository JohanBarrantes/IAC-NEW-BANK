# =========================================
# IAM User para GitHub Actions
# =========================================
resource "aws_iam_user" "github_actions" {
  name = "${var.project}-github-actions-${var.env}"
}

# =========================================
# Política para S3 y CloudFront
# =========================================
resource "aws_iam_user_policy" "github_actions_policy" {
  name = "${var.project}-github-actions-policy-${var.env}"
  user = aws_iam_user.github_actions.name

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      # Permiso para listar buckets
      {
        Effect = "Allow",
        Action = "s3:ListBucket",
        Resource = [
          "arn:aws:s3:::${var.lambda_artifacts_bucket}",
          "arn:aws:s3:::${var.project}-frontend-${var.env}"
        ]
      },
      # Permisos sobre objetos dentro de los buckets
      {
        Effect = "Allow",
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket" 
        ],
        Resource = [
          "arn:aws:s3:::${var.lambda_artifacts_bucket}/*",
          "arn:aws:s3:::${var.project}-frontend-${var.env}/*"
        ]
      },
      # Permiso para invalidar CloudFront
      {
        Effect = "Allow",
        Action = [
          "cloudfront:CreateInvalidation"
        ],
        Resource = "*"
      }
    ]
  })
}

# =========================================
# Credenciales programáticas
# =========================================
resource "aws_iam_access_key" "github_actions" {
  user = aws_iam_user.github_actions.name
}
