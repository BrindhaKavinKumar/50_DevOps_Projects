terraform {
  backend "s3" {
    bucket = "multienv-bucket-statefile"
    key = "prod/terraform.tfstate"
    region = "eu-central-1"
    dynamodb_table = "terraform-lock"
    
  }
}