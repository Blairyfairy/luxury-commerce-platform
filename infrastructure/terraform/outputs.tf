output "bucket_name" { value = aws_s3_bucket.storefront.bucket }
output "cloudfront_distribution_id" { value = aws_cloudfront_distribution.storefront.id }
output "cloudfront_domain_name" { value = aws_cloudfront_distribution.storefront.domain_name }
