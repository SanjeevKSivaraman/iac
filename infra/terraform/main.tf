# ------------------------------------------------------------------------------
# S3 bucket — compliant with policy: not public, encrypted
# ------------------------------------------------------------------------------

resource "aws_s3_bucket" "main" {
  bucket_prefix = "${var.bucket_name_prefix}-${var.environment}-"
}

# Gate: S3 bucket must not be public
# This resource satisfies the Sentinel policy "s3-bucket-not-public"
resource "aws_s3_bucket_public_access_block" "main" {
  bucket = aws_s3_bucket.main.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Gate: S3 bucket must be encrypted
# This resource satisfies the Sentinel policy "s3-bucket-encrypted"
resource "aws_s3_bucket_server_side_encryption_configuration" "main" {
  bucket = aws_s3_bucket.main.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
    bucket_key_enabled = true
  }
}
