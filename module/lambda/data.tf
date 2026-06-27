 # IAM role for Lambda execution
data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

data "archive_file" "login" {
  type        = "zip"
  source_file = "${path.module}/code/login/login.py"
  output_path = "${path.module}/zip/login.zip"
}

data "archive_file" "signup" {
  type        = "zip"
  source_file = "${path.module}/code/signup/signup.py"
  output_path = "${path.module}/zip/signup.zip"
}