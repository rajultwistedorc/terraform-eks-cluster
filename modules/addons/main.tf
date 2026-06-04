locals {
  addons = {
    vpc-cni = {
      version                 = var.vpc_cni_version
      resolve_conflicts_create = var.resolve_conflicts_on_create
      resolve_conflicts_update = var.resolve_conflicts_on_update
      service_account_role_arn = var.vpc_cni_irsa_role_arn
    }
    kube-proxy = {
      version                 = var.kube_proxy_version
      resolve_conflicts_create = var.resolve_conflicts_on_create
      resolve_conflicts_update = var.resolve_conflicts_on_update
      service_account_role_arn = null
    }
    coredns = {
      version                 = var.coredns_version
      resolve_conflicts_create = var.resolve_conflicts_on_create
      resolve_conflicts_update = var.resolve_conflicts_on_update
      service_account_role_arn = null
    }
  }
}

resource "aws_eks_addon" "this" {
  for_each = local.addons

  cluster_name = var.cluster_name
  addon_name   = each.key
  addon_version = each.value.version

  resolve_conflicts_on_create = each.value.resolve_conflicts_create
  resolve_conflicts_on_update = each.value.resolve_conflicts_update

  service_account_role_arn = each.value.service_account_role_arn

  tags = var.tags
}
