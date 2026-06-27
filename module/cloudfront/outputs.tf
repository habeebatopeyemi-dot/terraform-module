output "cloudfront_distribution" {
    value = aws_cloudfront_distribution.s3_distribution
}

output "origin_access_control" {
    value = aws_cloudfront_origin_access_control.default
}


