terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.52.0"
    }
  }

  backend "s3" {
    bucket         = "my-bucket-7657dfdb"
    key            = "terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "my-bucket-20-table"
  }
}

