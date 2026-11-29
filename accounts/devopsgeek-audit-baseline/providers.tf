provider "aws" {
  region = "eu-central-1"

  default_tags {
    tags = {
      Project   = "aws-landing-zone"
      ManagedBy = "Terraform"
    }
  }
}

provider "aws" {
  alias  = "target"
  region = "eu-central-1"

  assume_role {
    role_arn = data.terraform_remote_state.account.outputs.access_role_arn
  }

  default_tags {
    tags = {
      Project   = "aws-landing-zone"
      ManagedBy = "Terraform"
    }
  }
}
