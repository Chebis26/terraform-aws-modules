data "aws_caller_identity" "current" {}

resource "aws_kms_key" "this" {
  description              = var.description
  deletion_window_in_days  = var.deletion_window_in_days
  enable_key_rotation      = true
  multi_region             = var.multi_region
  is_enabled               = true

  policy = var.key_policy != null ? var.key_policy : jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "EnableRootAccountAccess"
        Effect = "Allow"
        Principal = { AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root" }
        Action   = ["kms:*"]
        Resource = "*"
      },
      {
        Sid    = "AllowCloudWatchLogs"
        Effect = "Allow"
        Principal = { Service = "logs.amazonaws.com" }
        Action   = ["kms:Encrypt","kms:Decrypt","kms:GenerateDataKey","kms:DescribeKey"]
        Resource = "*"
      }
    ]
  })

  tags = merge(var.tags, { Name = var.name })
}

resource "aws_kms_alias" "this" {
  name          = "alias/${var.name}"
  target_key_id = aws_kms_key.this.key_id
}

resource "aws_kms_replica_key" "this" {
  count           = var.multi_region && var.replica_region != null ? 1 : 0
  description     = "${var.description} (replica)"
  primary_key_arn = aws_kms_key.this.arn
  provider        = aws.replica
  tags            = var.tags
}

output "key_id"  { value = aws_kms_key.this.key_id }
output "key_arn" { value = aws_kms_key.this.arn }
output "alias"   { value = aws_kms_alias.this.name }
