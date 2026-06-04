output "node_group_arn" {
  description = "EKS node group ARN"
  value       = aws_eks_node_group.this.arn
}

output "node_group_id" {
  description = "EKS node group ID"
  value       = aws_eks_node_group.this.id
}

output "node_role_arn" {
  description = "IAM role ARN for worker nodes"
  value       = aws_iam_role.node.arn
}

output "node_role_name" {
  description = "IAM role name for worker nodes"
  value       = aws_iam_role.node.name
}

output "launch_template_id" {
  description = "Launch template ID if enabled"
  value       = try(aws_launch_template.node[0].id, null)
}
