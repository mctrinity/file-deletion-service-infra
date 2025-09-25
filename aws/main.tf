# S3 bucket for app test files (state bucket is managed by bootstrap)
resource "aws_s3_bucket" "app" {
  bucket        = var.s3_bucket_name
  force_destroy = true

  tags = {
    Name        = "File Deletion App Bucket"
    Environment = "test"
    Purpose     = "file-deletion-testing"
  }
}
