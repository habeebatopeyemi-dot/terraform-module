resource "aws_api_gateway_rest_api" "PracticeAPI" {
  name        = var.api_name
  description = "API Gateway for serverless application"
}

resource "aws_api_gateway_resource" "Demo" {
  rest_api_id = aws_api_gateway_rest_api.PracticeAPI.id
  parent_id   = aws_api_gateway_rest_api.PracticeAPI.root_resource_id
  path_part   = "Demo"
}

resource "aws_api_gateway_method" "any" {
  rest_api_id   = aws_api_gateway_rest_api.PracticeAPI.id
  resource_id   = aws_api_gateway_resource.Demo.id
  http_method   = "ANY"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "lambda" {
  rest_api_id             = aws_api_gateway_rest_api.PracticeAPI.id
  resource_id             = aws_api_gateway_resource.Demo.id
  http_method             = aws_api_gateway_method.any.http_method
  integration_http_method = "POST" 
  type                    = "AWS_PROXY"
  uri                     = var.lambda_invoke_arn
}

resource "aws_api_gateway_deployment" "APIdeployment" {
  depends_on  = [aws_api_gateway_integration.lambda]
  rest_api_id = aws_api_gateway_rest_api.PracticeAPI.id
}

resource "aws_api_gateway_stage" "APIstage" {
  deployment_id = aws_api_gateway_deployment.APIdeployment.id
  rest_api_id   = aws_api_gateway_rest_api.PracticeAPI.id
  stage_name    = var.environment
}

resource "aws_lambda_permission" "apigw_lambda" {
  statement_id  = "AllowExecutionFromAPIGateway"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_function_name
  principal     = "apigateway.amazonaws.com"

  
  source_arn = "${aws_api_gateway_rest_api.PracticeAPI.execution_arn}/*/*"
}