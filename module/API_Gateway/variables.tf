variable "api_name" {
    type = string
    description = "the name of the API Gateway REST API"
}

variable "lambda_invoke_arn" {
    type = string
    description = "the invoke ARN of the lambda function"
}

variable "lambda_function_name" {
    type = string
    description = "the name of the lambda function"
}

variable "environment" {
    type = string
    description = "the deployment environment (dev)"
}