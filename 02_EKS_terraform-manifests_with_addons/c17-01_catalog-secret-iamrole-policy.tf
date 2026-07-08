resource "aws_iam_policy" "catalog_secret_iam_policy" {
  name        = "${local.name}-CatalogSecretIAMPolicy"
  path        = "/"
  description = "IAM Policy for accessing catalog secret"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ],
        Resource = "arn:aws:secretsmanager:us-east-1:880247665350:secret:catalog-db-secret*"
      }
    ]
  })
}


resource "aws_iam_role" "catalog_secret_iam_role" {
  name = "${local.name}-catalog-secret-iam-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json

  tags = {
    Name        = "${local.name}-catalog-secret-iam-role"
    Environment = var.environment_name
    Component   = "Catalog Secret Access"
  }
  
}

resource "aws_iam_role_policy_attachment" "catalog_secret_iam_role_policy_attachment" {
  role       = aws_iam_role.catalog_secret_iam_role.name
  policy_arn = aws_iam_policy.catalog_secret_iam_policy.arn
}