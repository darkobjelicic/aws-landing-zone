provider "aws" {
  region  = "eu-central-1"
  profile = "devopsgeek-admin"

  default_tags {
    tags = {
      Project   = "aws-landing-zone"
      ManagedBy = "Terraform"
    }
  }
}