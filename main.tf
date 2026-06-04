terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.40.0, < 6.0.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = ">= 4.0.0"
    }
  }

  # backend "s3" {
  #   bucket         = "your-terraform-state-bucket"
  #   key            = "eks/terraform.tfstate"
  #   region         = "us-east-1"
  #   encrypt        = true
  #   dynamodb_table = "terraform-locks"
  # }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = merge(
      var.common_tags,
      {
        Environment = var.environment
        ManagedBy   = "terraform"
        Project     = var.project_name
      }
    )
  }
}

data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

module "eks" {
  source = "./modules/eks"

  cluster_name       = var.cluster_name
  kubernetes_version = var.kubernetes_version
  subnet_ids         = var.subnet_ids
  endpoint_public_access  = var.endpoint_public_access
  endpoint_private_access = var.endpoint_private_access
  public_access_cidrs     = var.public_access_cidrs
  enabled_cluster_log_types = var.enabled_cluster_log_types
  encryption_kms_key_arn    = var.encryption_kms_key_arn
  service_ipv4_cidr         = var.service_ipv4_cidr

  tags = var.common_tags
}

module "node_group" {
  source = "./modules/node-group"

  cluster_name    = module.eks.cluster_name
  cluster_version = module.eks.cluster_version
  subnet_ids      = var.subnet_ids

  node_group_name = var.node_group_name
  instance_types  = var.instance_types
  capacity_type   = var.capacity_type
  disk_size       = var.disk_size
  desired_size    = var.desired_size
  min_size        = var.min_size
  max_size        = var.max_size
  labels          = var.node_labels
  taints          = var.node_taints

  depends_on = [module.eks]

  tags = var.common_tags
}

module "addons" {
  source = "./modules/addons"

  cluster_name      = module.eks.cluster_name
  cluster_version   = module.eks.cluster_version
  oidc_provider_arn = module.eks.oidc_provider_arn

  vpc_cni_version    = var.vpc_cni_version
  kube_proxy_version = var.kube_proxy_version
  coredns_version    = var.coredns_version

  resolve_conflicts_on_create = var.addon_resolve_conflicts_on_create
  resolve_conflicts_on_update = var.addon_resolve_conflicts_on_update

  depends_on = [module.node_group]
}

module "irsa" {
  source = "./modules/irsa"
  count  = length(var.irsa_roles)

  role_name            = var.irsa_roles[count.index].role_name
  namespace            = var.irsa_roles[count.index].namespace
  service_account_name = var.irsa_roles[count.index].service_account_name
  policy_arns          = var.irsa_roles[count.index].policy_arns
  inline_policy_json   = try(var.irsa_roles[count.index].inline_policy_json, null)

  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_provider_url = module.eks.oidc_provider_url

  tags = var.common_tags
}
