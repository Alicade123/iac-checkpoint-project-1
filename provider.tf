terraform {
  # Any Terraform CLI version from 1.5.0 up to (but not including) 2.0.0 can run this project.
  required_version = ">= 1.5.0, < 2.0.0"

  required_providers {
    # "~> 6.0" means: any 6.x version of the AWS provider, but not 7.0 or later.
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}
