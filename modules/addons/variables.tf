variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "cluster_version" {
  description = "EKS cluster version (used for addon compatibility planning)"
  type        = string
}

variable "oidc_provider_arn" {
  description = "OIDC provider ARN (for optional IRSA on vpc-cni)"
  type        = string
  default     = null
}

variable "vpc_cni_version" {
  description = "vpc-cni addon version (null = default/latest)"
  type        = string
  default     = null
}

variable "kube_proxy_version" {
  description = "kube-proxy addon version"
  type        = string
  default     = null
}

variable "coredns_version" {
  description = "coredns addon version"
  type        = string
  default     = null
}

variable "vpc_cni_irsa_role_arn" {
  description = "IAM role ARN for vpc-cni service account (optional IRSA)"
  type        = string
  default     = null
}

variable "resolve_conflicts_on_create" {
  description = "Conflict resolution on addon create"
  type        = string
  default     = "OVERWRITE"
}

variable "resolve_conflicts_on_update" {
  description = "Conflict resolution on addon update"
  type        = string
  default     = "OVERWRITE"
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
