terraform {
    required_version = ">= 1.5.0"
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 5.0"
        }
        random = {
            source  = "hashicorp/random"
            version = "~> 3.0"
            }
    }
    backend "s3" {
        bucket         = "venkat-terraform-state-2024"
        key            = "prod/terraform.tfstate"
        region         = "ap-south-1"
        dynamodb_table = "terraform-state-lock"
        encrypt        = true
    }
}

provider "aws" {
    region = "ap-south-1"
    default_tags {
        tags = {
            Project = "terraform-aws-infra"
            Owner   = "Venkat Raghava"
            Environment = var.environment
            ManagedBy = "Terraform"
        }
    }
}
