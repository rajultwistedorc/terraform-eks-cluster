variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs for the EKS control plane"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID for cluster security group (inferred from subnet if null)"
  type        = string
  default     = null
}

variable "endpoint_public_access" {
  description = "Enable public API endpoint"
  type        = bool
  default     = false
}

variable "endpoint_private_access" {
  description = "Enable private API endpoint"
  type        = bool
  default     = true
}

variable "public_access_cidrs" {
  description = "CIDRs allowed for public endpoint access"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "enabled_cluster_log_types" {
  description = "Control plane log types"
  type        = list(string)
  default     = []
}

variable "log_retention_in_days" {
  description = "CloudWatch log retention for control plane logs"
  type        = number
  default     = 90
}

variable "log_kms_key_id" {
  description = "KMS key for CloudWatch log encryption"
  type        = string
  default     = null
}

variable "encryption_kms_key_arn" {
  description = "KMS key for secrets encryption"
  type        = string
  default     = null
}

variable "service_ipv4_cidr" {
  description = "Kubernetes service CIDR"
  type        = string
  default     = null
}

variable "cluster_security_group_id" {
  description = "Optional additional SG for node-to-API ingress rule"
  type        = string
  default     = null
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
