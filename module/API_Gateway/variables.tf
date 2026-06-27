variable "api_name" {
    type = string
    description = "the name of the API Gateway REST API"
}

variable "login_lambda_invoke_arn" {
    type = string
    description = "the invoke ARN of the login lambda function"
}

variable "login_lambda_function_name" {
    type = string
    description = "the name of the login lambda function"
}

variable "signup_lambda_invoke_arn" {
    type = string
    description = "the invoke ARN of the signup lambda function"
}

variable "signup_lambda_function_name" {
    type = string
    description = "the name of the signup lambda function"
}

variable "environment" {
    type = string
    description = "the deployment environment (dev)"
}