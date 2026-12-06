output "ssm_node_access_permission_set_arn" {
  description = "ARN of the SSMNodeAccess permission set"
  value       = aws_ssoadmin_permission_set.ssm_node_access.arn
}
