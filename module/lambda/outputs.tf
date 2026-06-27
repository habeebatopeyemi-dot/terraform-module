output "login_function_name" {
  value       = aws_lambda_function.login_function.function_name
  description = "the name of the login function"
}

output "signup_function_name" {
  value       = aws_lambda_function.signup_function.function_name
  description = "the name of the signup function"
}

output "login_invoke_arn" {
   value       = aws_lambda_function.login_function.invoke_arn
   description = "the invoke ARN used for API Gateway"
}

output "signup_invoke_arn" {
   value       = aws_lambda_function.signup_function.invoke_arn
   description = "the invoke ARN used for API Gateway"
}
