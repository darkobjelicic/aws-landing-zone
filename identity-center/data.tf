data "aws_ssoadmin_instances" "this" {}

data "aws_identitystore_group" "operators" {
  identity_store_id = data.aws_ssoadmin_instances.this.identity_store_ids[0]

  alternate_identifier {
    unique_attribute {
      attribute_path  = "DisplayName"
      attribute_value = "Operators"
    }
  }
}

data "terraform_remote_state" "kubeadm_platform_account" {
  backend = "s3"

  config = {
    bucket = "devopsgeek-tfstate-942893240157"
    key    = "landing-zone/kubeadm-platform-account/terraform.tfstate"
    region = "eu-central-1"
  }
}
