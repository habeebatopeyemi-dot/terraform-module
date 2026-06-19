output "lambda_function_name" {
  value = aws_lambda_function.lambda_function.function_name
  description = "the name of the lambda function"
}

output "lambda_invoke_arn" {
   value = aws_lambda_function.lambda_function.invoke_arn
   description = "the invoke ARN used for API Gateway"
}