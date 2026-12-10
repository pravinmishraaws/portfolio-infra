output "site_bucket_name" {
  description = "Name of the private S3 bucket that holds the site files."
  value       = aws_s3_bucket.site.id
}

output "site_bucket_arn" {
  description = "ARN of the private S3 bucket that holds the site files."
  value       = aws_s3_bucket.site.arn
}

output "cloudfront_distribution_id" {
  description = "ID of the CloudFront distribution that serves the site."
  value       = aws_cloudfront_distribution.site.id
}

output "site_url" {
  description = "HTTPS URL of the site on its CloudFront default domain."
  value       = "https://${aws_cloudfront_distribution.site.domain_name}"
}
