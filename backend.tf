terraform {
  backend "s3" {
    bucket = "proj-1-backend"
    key    = "multi-env/terraform.tfstate"
    region = "us-east-1"
  }
}