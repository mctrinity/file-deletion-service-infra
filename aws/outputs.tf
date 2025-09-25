output "s3_bucket_name" {
  description = "S3 bucket name for file deletion tests"
  value       = aws_s3_bucket.app.bucket
}

output "s3_bucket_arn" {
  description = "S3 bucket ARN"
  value       = aws_s3_bucket.app.arn
}
