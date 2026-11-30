terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~>6.0"
    }
  }
}

provider "aws" {
  alias   = "oregon"
  region  = "us-west-2"
  profile = "work-saml"
}