resource "aws_s3_bucket" "practice_bucket" {
    bucket =  var.bucket_name

    tags = {
        Name       = "my bucket"
        Environment = var.environment
    }
}

# See https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/private-content-restricting-access-to-s3.html
data "aws_iam_policy_document" "origin_bucket_policy" {
  statement {
    sid    = "AllowCloudFrontServicePrincipalReadWrite"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    actions = [
      "s3:GetObject",
      "s3:PutObject",
    ]

    resources = [
      "${aws_s3_bucket.practice_bucket.arn}/*",
    ]
  }
}

resource "aws_s3_bucket_policy" "b" {
  bucket = aws_s3_bucket.practice_bucket.bucket
  policy = data.aws_iam_policy_document.origin_bucket_policy.json
}
