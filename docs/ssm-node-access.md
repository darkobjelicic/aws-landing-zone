# SSM Node Access

`identity-center/` creates a permission set, `SSMNodeAccess`, assigned to the `Operators` group on the `kubeadm-platform` account. It replaces using AdministratorAccess for routine SSH-over-SSM access to [aws-kubeadm-platform](https://github.com/darkobjelicic/aws-kubeadm-platform) cluster nodes.

## What it grants

Scoped to EC2 instances tagged `Project = aws-kubeadm-platform` only:

- `ec2-instance-connect:SendSSHPublicKey` - push an ephemeral SSH key (60s validity) to an instance
- `ssm:StartSession` - on the tagged instances, and on the `AWS-StartSSHSession` document
- `ec2:DescribeInstances` - unscoped, read-only, to find instance IDs
- `ssm:TerminateSession` / `ssm:ResumeSession` - scoped to the caller's own sessions (`${aws:userid}-*`)

Nothing else - no resource creation, no IAM, no S3.

## Prerequisite (manual, one-time)

The `Operators` Identity Center group is managed outside Terraform (same convention as the existing `Admin` group) - created and populated by hand in the IAM Identity Center console before `identity-center/` can reference it via data source.

## Using it

1. Configure an AWS CLI profile against this permission set:
   ```bash
   aws configure sso
   ```
   Pick the `kubeadm-platform` account and the `SSMNodeAccess` permission set when prompted. Give the profile a name, e.g. `kubeadm-ssm`.
2. Log in when the session expires:
   ```bash
   aws sso login --profile kubeadm-ssm
   ```
3. Connect to a node:
   ```bash
   aws ec2-instance-connect ssh --instance-id i-xxxxxxxxxxxxxxxxx --connection-type ssm --profile kubeadm-ssm
   ```
