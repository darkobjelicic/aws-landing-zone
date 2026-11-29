data "terraform_remote_state" "account" {
  backend = "local"

  config = {
    path = "../devopsgeek-tfstate-account/terraform.tfstate"
  }
}

data "terraform_remote_state" "kubeadm_platform_account" {
  backend = "s3"

  config = {
    bucket  = "devopsgeek-tfstate-942893240157"
    key     = "landing-zone/kubeadm-platform-account/terraform.tfstate"
    region  = "eu-central-1"
    profile = "devopsgeek-admin"
  }
}

module "baseline" {
  source = "../../modules/account-baseline"

  providers = {
    aws        = aws
    aws.target = aws.target
  }
}
