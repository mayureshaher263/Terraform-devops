terraform {

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }

  }

}

terraform {
  backend "s3" {
    bucket         = "remote-backend-s3-29251704"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "remote_backend_dynamodb"

  }
}
