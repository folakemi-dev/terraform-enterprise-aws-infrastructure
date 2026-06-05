terraform {
  backend "s3" {
    bucket         = "terraform-state-folakemi"
    key            = "dev/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}