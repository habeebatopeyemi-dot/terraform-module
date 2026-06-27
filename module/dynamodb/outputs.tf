output "table_name" {
    value = aws_dynamodb_table.basic_dynamodb-table.name
    description = "the name of the DynamoDB table"
}

output "table_arn" {
    value = aws_dynamodb_table.basic_dynamodb-table.arn
    description = "the ARN of the DynamoDB table"
}