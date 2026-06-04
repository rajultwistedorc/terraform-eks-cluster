output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "cluster_arn" {
  description = "EKS cluster ARN"
  value       = module.eks.cluster_arn
}

output "cluster_endpoint" {
  description = "EKS API server endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_version" {
  description = "Kubernetes version running on the cluster"
  value       = module.eks.cluster_version
}

output "cluster_certificate_authority_data" {
  description = "Base64-encoded CA certificate for the cluster"
  value       = module.eks.cluster_certificate_authority_data
  sensitive   = true
}

output "cluster_security_group_id" {
  description = "Cluster security group ID"
  value       = module.eks.cluster_security_group_id
}

output "oidc_provider_arn" {
  description = "ARN of the OIDC provider for IRSA"
  value       = module.eks.oidc_provider_arn
}

output "oidc_provider_url" {
  description = "URL of the OIDC provider (without https://)"
  value       = module.eks.oidc_provider_url
}

output "node_group_arn" {
  description = "EKS node group ARN"
  value       = module.node_group.node_group_arn
}

output "node_role_arn" {
  description = "IAM role ARN attached to worker nodes"
  value       = module.node_group.node_role_arn
}

output "addon_versions" {
  description = "Deployed EKS addon versions"
  value       = module.addons.addon_versions
}

output "irsa_role_arns" {
  description = "ARNs of IRSA IAM roles created"
  value       = [for m in module.irsa : m.role_arn]
}

output "configure_kubectl" {
  description = "Command to merge kubeconfig for this cluster"
  value       = "aws eks update-kubeconfig --region ${var.aws_region} --name ${module.eks.cluster_name}"
}
