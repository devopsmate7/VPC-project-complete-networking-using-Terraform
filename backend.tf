terraform {
  backend "s3" {
    bucket  = "devopsmate7-terraform-state-bucket"
    key     = "vpc-complete-networking/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}

