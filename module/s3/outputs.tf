output "bucket_id" {
    value = aws_s3_bucket.my_bucket.id
    description = "the ID of the bucket"

}

output "bucket_arn" {
    value = aws_s3_bucket.my_bucket.arn
    description = "the ARN ofnthe bucket"
}