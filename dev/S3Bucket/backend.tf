terraform {
    backend "s3" {
      bucket = "terraform-state-bukcet-kfg"
      region = "us-west-2"
      key = "s3/terraform.tfstate"
    }
    
}