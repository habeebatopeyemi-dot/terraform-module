variable "login_role_arn" {
    type        = string
    description = "login_role_ARN_of_lambda_function"
}

variable "signup_role_arn" {
    type        = string
    description = "signup_role_ARN_of_lambda_function"
}

variable "lambda_function_names" {
    type        = list(string)
}

variable "aws_region" {
    type        = string
    default     = "eu-north-1"
}

variable "environment" {
    type        = string
    description = "the deployment environment (dev)"
}

variable "dynamodb_table_name" {
    type        = string
    description = "the table name passed from the dynamodb module"
}

variable "s3_bucket_arn" {
    type        = string
    description = "the S3 bucket ARN passed from the s3 module"
}