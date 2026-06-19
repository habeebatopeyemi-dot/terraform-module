variable "lambda_function_name" {
    type = string
    description = "the name of the lambda function"
}

variable "environment" {
    type = string
    description = "the deployment environment (dev)"
}

variable "dynamodb_table_name" {
    type = string
    description = "the table name passed from the dynamodb module"
}

variable "s3_bucket_arn" {
    type = string
    description = "the S3 bucket ARN passed from the s3 module"
}