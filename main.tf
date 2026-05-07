terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "s3" {
  source = "./stack/s3"
}

module "cognito" {
  source = "./stack/cognito"

  # After login, redirect to CloudFront URL (/) which serves website/index.html
  app_host = module.s3.cloudfront_domain_name
}
