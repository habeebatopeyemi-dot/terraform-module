#  Lambda login function
resource "aws_lambda_function" "login_function" {
  filename      = data.archive_file.login.output_path
  function_name = "login_function"
  role          = var.login_role_arn
  handler       = "login.handler"
  code_sha256   = data.archive_file.login.output_base64sha256

  runtime = "python3.14"

  environment {
    variables = {
      ENVIRONMENT = var.environment
      LOG_LEVEL   = "info"
      dynamodb_table_name = var.dynamodb_table_name
    }
  }

  tags = {
    Environment = var.environment
    Application = "example"
  }
}

# Lambda signup function
resource "aws_lambda_function" "signup_function" {
  filename      = data.archive_file.signup.output_path
  function_name = "signup_function"
  role          = var.signup_role_arn
  handler       = "signup.handler"
  code_sha256   = data.archive_file.signup.output_base64sha256

  runtime       = "python3.14"

  environment {
    variables = {
      ENVIRONMENT         = "development"
      LOG_LEVEL           = "info"
      dynamodb_table_name = var.dynamodb_table_name
    }
  }

  tags = {
    Environment = "development"
    Application = "example"
  }
}