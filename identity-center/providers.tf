provider "aws" {
  region = "eu-central-1"

  default_tags {
    tags = {
      Project   = "aws-landing-zone"
      ManagedBy = "Terraform"
    }
  }
}
