resource "aws_s3_bucket" "storefront" {
  bucket_prefix = "${var.project_name}-"
}
resource "aws_s3_bucket_public_access_block" "storefront" {
  bucket = aws_s3_bucket.storefront.id
  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = true
  restrict_public_buckets = true
}
resource "aws_cloudfront_origin_access_control" "storefront" {
  name = "${var.project_name}-oac"
  description = "Private S3 origin access"
  origin_access_control_origin_type = "s3"
  signing_behavior = "always"
  signing_protocol = "sigv4"
}
resource "aws_cloudfront_distribution" "storefront" {
  enabled = true
  default_root_object = "index.html"
  origin {
    domain_name = aws_s3_bucket.storefront.bucket_regional_domain_name
    origin_id = "storefront-s3"
    origin_access_control_id = aws_cloudfront_origin_access_control.storefront.id
  }
  default_cache_behavior {
    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods = ["GET", "HEAD"]
    target_origin_id = "storefront-s3"
    viewer_protocol_policy = "redirect-to-https"
    forwarded_values { query_string = false cookies { forward = "none" } }
  }
  restrictions { geo_restriction { restriction_type = "none" } }
  viewer_certificate { cloudfront_default_certificate = true }
}
data "aws_iam_policy_document" "storefront" {
  statement {
    actions = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.storefront.arn}/*"]
    principals { type = "Service" identifiers = ["cloudfront.amazonaws.com"] }
    condition {
      test = "StringEquals"
      variable = "AWS:SourceArn"
      values = [aws_cloudfront_distribution.storefront.arn]
    }
  }
}
resource "aws_s3_bucket_policy" "storefront" {
  bucket = aws_s3_bucket.storefront.id
  policy = data.aws_iam_policy_document.storefront.json
}
