# Implemente os cinco recursos do roteiro da Sprint 5, um por passo:
# 1. aws_s3_bucket.state
resource "aws_s3_bucket" "state" {
  bucket = var.backend_bucket
  lifecycle {
    prevent_destroy = true
  }
}
# 2. aws_s3_bucket_public_access_block.state
resource "aws_s3_bucket_public_access_block" "state" {
  bucket                  = aws_s3_bucket.state.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
# 3. aws_s3_bucket_ownership_controls.state
resource "aws_s3_bucket_ownership_controls" "state" {
  bucket = aws_s3_bucket.state.id
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}
# 4. aws_s3_bucket_server_side_encryption_configuration.state
resource "aws_s3_bucket_server_side_encryption_configuration" "state" {
  bucket = aws_s3_bucket.state.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
# 5. aws_s3_bucket_versioning.state
resource "aws_s3_bucket_versioning" "state" {
  bucket = aws_s3_bucket.state.id
  versioning_configuration {
    status = "Enabled"
  }
}
# Adicione os blocos completos ao final, preservando os anteriores.
# Esta stack cria um bucket novo e mantém seu próprio state local.
