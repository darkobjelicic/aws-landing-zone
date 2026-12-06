resource "aws_ssoadmin_permission_set" "ssm_node_access" {
  name             = "SSMNodeAccess"
  description      = "SSH-over-SSM access to aws-kubeadm-platform EC2 instances, scoped by resource tag. Replaces AdministratorAccess for routine node access."
  instance_arn     = data.aws_ssoadmin_instances.this.arns[0]
  session_duration = "PT4H"
}

resource "aws_ssoadmin_permission_set_inline_policy" "ssm_node_access" {
  instance_arn       = data.aws_ssoadmin_instances.this.arns[0]
  permission_set_arn = aws_ssoadmin_permission_set.ssm_node_access.arn

  inline_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "SendSSHPublicKey"
        Effect   = "Allow"
        Action   = "ec2-instance-connect:SendSSHPublicKey"
        Resource = "arn:aws:ec2:*:*:instance/*"
        Condition = {
          StringEquals = {
            "ec2:ResourceTag/Project" = "aws-kubeadm-platform"
          }
        }
      },
      {
        Sid      = "DescribeInstances"
        Effect   = "Allow"
        Action   = "ec2:DescribeInstances"
        Resource = "*"
      },
      {
        Sid      = "StartSessionOnInstance"
        Effect   = "Allow"
        Action   = "ssm:StartSession"
        Resource = "arn:aws:ec2:*:*:instance/*"
        Condition = {
          StringEquals = {
            "ssm:resourceTag/Project" = "aws-kubeadm-platform"
          }
        }
      },
      {
        Sid      = "StartSessionDocument"
        Effect   = "Allow"
        Action   = "ssm:StartSession"
        Resource = "arn:aws:ssm:*:*:document/AWS-StartSSHSession"
      },
      {
        Sid    = "SessionLifecycle"
        Effect = "Allow"
        Action = [
          "ssm:TerminateSession",
          "ssm:ResumeSession",
        ]
        Resource = "arn:aws:ssm:*:*:session/$${aws:userid}-*"
      }
    ]
  })
}

resource "aws_ssoadmin_account_assignment" "ssm_node_access" {
  instance_arn       = data.aws_ssoadmin_instances.this.arns[0]
  permission_set_arn = aws_ssoadmin_permission_set.ssm_node_access.arn

  principal_id   = data.aws_identitystore_group.operators.group_id
  principal_type = "GROUP"

  target_id   = data.terraform_remote_state.kubeadm_platform_account.outputs.account_id
  target_type = "AWS_ACCOUNT"
}
