terraform {
  required_version = ">=1.5"
  required_providers {
    aws = {
      version = "~>6.5"
      source  = "hashicorp/aws"
    }
  }
}
provider "aws" {
  region = "ap-south-1"
}