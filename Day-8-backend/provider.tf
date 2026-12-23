provider "aws" {
    region = "us-west-2"
    profile = "dev"
}

terraform {
  backend "s3" {
    bucket = "state-management-bucket123"
    region = "us-west-2"
    key = "backend/terraform.tfstate"
    use_lockfile = true
    profile = "dev"
    shared_credentials_files = [ "/root/.aws/credentials" ]  
  }
}