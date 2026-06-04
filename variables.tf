variable "aws_region" {
  description = "AWS region for the EKS cluster"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (e.g. dev, staging, prod)"
  type        = string
}

variable "project_name" {
  description = "Project name used in default tags"
  type        = string
  default     = "eks-cluster"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS control plane"
  type        = string
  default     = "1.29"
}

variable "subnet_ids" {
  description = "Private subnet IDs for the EKS cluster and node groups (multi-AZ)"
  type        = list(string)
}

variable "endpoint_public_access" {
  description = "Enable public API server endpoint"
  type        = bool
  default     = false
}

variable "endpoint_private_access" {
  description = "Enable private API server endpoint"
  type        = bool
  default     = true
}

variable "public_access_cidrs" {
  description = "CIDR blocks allowed to access the public API endpoint"
  type        = list(string)
  default     = []
}

variable "enabled_cluster_log_types" {
  description = "Control plane log types to enable"
  type        = list(string)
  default     = ["api", "audit", "authenticator", "controllerManager", "scheduler"]
}

variable "encryption_kms_key_arn" {
  description = "KMS key ARN for envelope encryption of Kubernetes secrets (optional)"
  type        = string
  default     = null
}

variable "service_ipv4_cidr" {
  description = "CIDR block for Kubernetes service IPs"
  type        = string
  default     = null
}

variable "node_group_name" {
  description = "EKS managed node group name"
  type        = string
  default     = "default"
}

variable "instance_types" {
  description = "EC2 instance types for the node group"
  type        = list(string)
  default     = ["m6i.large"]
}

variable "capacity_type" {
  description = "ON_DEMAND or SPOT"
  type        = string
  default     = "ON_DEMAND"

  validation {
    condition     = contains(["ON_DEMAND", "SPOT"], var.capacity_type)
    error_message = "capacity_type must be ON_DEMAND or SPOT."
  }
}

variable "disk_size" {
  description = "Root volume size in GiB for worker nodes"
  type        = number
  default     = 50
}

variable "desired_size" {
  description = "Desired number of nodes"
  type        = number
  default     = 3
}

variable "min_size" {
  description = "Minimum number of nodes"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum number of nodes"
  type        = number
  default     = 10
}

variable "node_labels" {
  description = "Kubernetes labels applied to nodes"
  type        = map(string)
  default     = {}
}

variable "node_taints" {
  description = "Kubernetes taints applied to nodes"
  type = list(object({
    key    = string
    value  = optional(string)
    effect = string
  }))
  default = []
}

variable "vpc_cni_version" {
  description = "EKS addon version for vpc-cni (null = latest compatible)"
  type        = string
  default     = null
}

variable "kube_proxy_version" {
  description = "EKS addon version for kube-proxy (null = latest compatible)"
  type        = string
  default     = null
}

variable "coredns_version" {
  description = "EKS addon version for coredns (null = latest compatible)"
  type        = string
  default     = null
}

variable "addon_resolve_conflicts_on_create" {
  description = "How to resolve addon conflicts on create (OVERWRITE, NONE, PRESERVE)"
  type        = string
  default     = "OVERWRITE"
}

variable "addon_resolve_conflicts_on_update" {
  description = "How to resolve addon conflicts on update"
  type        = string
  default     = "OVERWRITE"
}

variable "irsa_roles" {
  description = "IRSA roles to provision (empty list skips IRSA module instances)"
  type = list(object({
    role_name            = string
    namespace            = string
    service_account_name = string
    policy_arns          = list(string)
    inline_policy_json   = optional(string)
  }))
  default = []
}

variable "common_tags" {
  description = "Additional tags applied to all resources"
  type        = map(string)
  default     = {}
}
