output "bucket_name" {
  description = "Nome do bucket S3 privado."
  value       = aws_s3_bucket.portfolio.bucket
}

output "cloudfront_distribution_id" {
  description = "ID da distribuição CloudFront."
  value       = aws_cloudfront_distribution.portfolio.id
}

output "portfolio_url" {
  description = "URL HTTPS pública do portfólio."
  value       = "https://${aws_cloudfront_distribution.portfolio.domain_name}"
}
