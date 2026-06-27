provider "aws" {
    region = "eu-north-1"
}

module "api_gateway" {
  source               = "./module/API_Gateway"
  api_name             = "practice-demo-api"
  environment          = "dev"
  
  #  Lambda login function attributes
  login_lambda_function_name  = module.lambda.login_function_name
  login_lambda_invoke_arn     = module.lambda.login_invoke_arn
  #  Lambda signup function attributes
  signup_lambda_function_name = module.lambda.signup_function_name
  signup_lambda_invoke_arn    = module.lambda.signup_invoke_arn
}

module "cloudfront" {
  source               = "./module/cloudfront"
  domain_name          = module.s3.s3_domain_name
}

module "cognito" {
  source = "./module/cognito"
}

module "dynamodb" {
    source            = "./module/dynamodb"
    table_name        = "terraform-practice-user-table"
    environment       = "dev"
}
module "lambda" {
    source                = "./module/lambda"
    login_role_arn        = module.role.login_role_arn
    signup_role_arn       = module.role.signup_role_arn
    environment           = "dev"
    dynamodb_table_name   = module.dynamodb.table_name
    s3_bucket_arn         = module.s3.bucket_arn
    lambda_function_names = ["login_function", "signup_function"]
}

#module "network" {
  #source          = "./module/network"
  #environment = "dev"
#}

module "s3" {
    source           = "./module/s3"
    bucket_name      = "my-terraform-practice-s3-bucket"
    environment      = "dev"
}

module "role" {
    source = "./module/role"
}