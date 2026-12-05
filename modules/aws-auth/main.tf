terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 6.0" }
  }
}

provider "aws" { region = "eu-west-1" }

data "aws_caller_identity" "me" {}

output "aws_identity" { value = data.aws_caller_identity.me.arn }
