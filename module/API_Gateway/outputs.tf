output "rest_api_id" {
  value       = aws_api_gateway_rest_api.PracticeAPI.id
  description = "The REST API ID resource"
}

output "rest_api_arn" {
  value       = aws_api_gateway_rest_api.PracticeAPI.arn
  description = "Amazon Resource Name of the REST API"
}

output "rest_api_root_resource_id" {
  value       = aws_api_gateway_rest_api.PracticeAPI.root_resource_id
  description = "The resource ID of the REST API root path component"
}

output "stage_name" {
  value       = aws_api_gateway_stage.APIstage.stage_name
  description = "The deployment stage label"
}

output "invoke_url" {
  value       = aws_api_gateway_stage.APIstage.invoke_url
  description = "The deployment invoke URL endpoint"
}

output "execution_arn" {
  value       = aws_api_gateway_rest_api.PracticeAPI.execution_arn
  description = "The core execution ARN path needed to generate custom target authorization policies"
}
