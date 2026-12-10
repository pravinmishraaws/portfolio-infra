output "site_bucket_name" {
  description = "Name of the private S3 bucket that holds the site files."
  value       = aws_s3_bucket.site.id
}

output "site_bucket_arn" {
  description = "ARN of the private S3 bucket that holds the site files."
  value       = aws_s3_bucket.site.arn
}
