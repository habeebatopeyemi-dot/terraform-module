module "s3_bucket" {
    source           = "./module/s3"
    bucket_name      = "terraform-m4ace-module-practice"
    environment      = "dev"
}

module "dynamodb" {
    source            = "./module/dynamodb"
    table_name        = "terraform-practice-user-table"
    environment       = "dev"
}

module "lambda" {
    source               = "./module/lambda"
    lambda_function_name = "practice-processor"
    environment          = "dev"

  dynamodb_table_name  = module.dev_dynamodb.table_name
  s3_bucket_arn        = module.dev_s3_bucket.bucket_arn
}

module "api_gateway" {
  source               = "./module/API_Gateway"
  api_name             = "practice-demo-api"
  environment          = "dev"
  
  lambda_function_name = module.dev_lambda.lambda_function_name
  lambda_invoke_arn    = module.dev_lambda.lambda_invoke_arn
}

module "network" {
  source          = "./module/network"
  environment = "dev"
}
