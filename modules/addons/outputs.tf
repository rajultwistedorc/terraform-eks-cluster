output "addon_arns" {
  description = "Map of addon name to ARN"
  value       = { for k, v in aws_eks_addon.this : k => v.arn }
}

output "addon_versions" {
  description = "Map of addon name to deployed version"
  value       = { for k, v in aws_eks_addon.this : k => v.addon_version }
}
