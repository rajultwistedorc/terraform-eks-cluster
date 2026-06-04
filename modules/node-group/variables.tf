variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "cluster_version" {
  description = "EKS cluster Kubernetes version"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs for worker nodes"
  type        = list(string)
}

variable "node_group_name" {
  description = "Managed node group name"
  type        = string
}

variable "instance_types" {
  description = "EC2 instance types"
  type        = list(string)
}

variable "capacity_type" {
  description = "ON_DEMAND or SPOT"
  type        = string
  default     = "ON_DEMAND"
}

variable "disk_size" {
  description = "Root volume size in GiB"
  type        = number
  default     = 50
}

variable "disk_volume_type" {
  description = "EBS volume type when using launch template"
  type        = string
  default     = "gp3"
}

variable "use_launch_template" {
  description = "Use launch template for IMDSv2 and encrypted volumes"
  type        = bool
  default     = true
}

variable "desired_size" {
  description = "Desired node count"
  type        = number
}

variable "min_size" {
  description = "Minimum node count"
  type        = number
}

variable "max_size" {
  description = "Maximum node count"
  type        = number
}

variable "labels" {
  description = "Kubernetes node labels"
  type        = map(string)
  default     = {}
}

variable "taints" {
  description = "Kubernetes node taints"
  type = list(object({
    key    = string
    value  = optional(string)
    effect = string
  }))
  default = []
}

variable "max_unavailable_percentage" {
  description = "Max unavailable nodes during rolling update"
  type        = number
  default     = 33
}

variable "ec2_ssh_key" {
  description = "EC2 key pair for remote access (optional)"
  type        = string
  default     = null
}

variable "remote_access_security_group_ids" {
  description = "Security groups for SSH remote access"
  type        = list(string)
  default     = []
}

variable "enable_ssm" {
  description = "Attach SSM managed instance policy for Session Manager"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
