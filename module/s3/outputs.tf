output "bucket_id" {
    value = aws_s3_bucket.practice_bucket.id
    description = "the ID of the bucket"
}

output "bucket_arn" {
    value = aws_s3_bucket.practice_bucket.arn
    description = "the ARN of the bucket"
}
   
   output "s3_domain_name" {
     value = aws_s3_bucket.practice_bucket.bucket_domain_name
   }