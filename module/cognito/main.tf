resource "aws_cognito_user_pool_client" "client" {
  name = "client"

  user_pool_id = aws_cognito_user_pool.cognito.id

  depends_on = [ aws_cognito_user_pool.cognito ]
}

resource "aws_cognito_user_pool" "cognito" {
  name = "demo"

  schema {
    name                     = "user_role"
    attribute_data_type      = "String"
    mutable                  = true
    required                 = false
    string_attribute_constraints {}
  }

  password_policy {
    minimum_length                   = 8
    temporary_password_validity_days = 1
    require_lowercase                = true
    require_numbers                  = true
    require_symbols                  = true
    require_uppercase                = true
  }
}

resource "aws_cognito_user_pool_domain" "main" {
  domain       = "practice-domain"
  user_pool_id = aws_cognito_user_pool.cognito.id
  }

