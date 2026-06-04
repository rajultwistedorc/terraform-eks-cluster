# Terraform EKS Cluster

Production-oriented Terraform for deploying an **Amazon EKS** cluster with managed node groups, core addons (vpc-cni, kube-proxy, CoreDNS), **OIDC/IRSA**, and operational scripts.

## Architecture

```text
┌─────────────────────────────────────────────────────────────┐
│  Root (main.tf)                                             │
│  ├── modules/eks         Control plane + OIDC provider      │
│  ├── modules/node-group  Managed node group + IAM           │
│  ├── modules/addons      vpc-cni, kube-proxy, coredns       │
│  └── modules/irsa        IAM roles for service accounts     │
└─────────────────────────────────────────────────────────────┘
```

## Prerequisites

- Terraform >= 1.5
- AWS CLI v2 configured with credentials
- Existing VPC with **private subnets** in multiple AZs
- IAM permissions for EKS, EC2, IAM, CloudWatch Logs, and KMS (if encrypting secrets)

## Quick start

1. Copy example variables:

   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Edit `terraform.tfvars` with your subnet IDs, cluster name, and sizing.

3. Initialize and apply:

   ```bash
   make init
   make plan
   make apply
   ```

4. Configure kubectl and validate:

   ```bash
   make kubeconfig
   make validate-cluster
   ```

## Remote state (recommended)

Uncomment and configure the `backend "s3"` block in `main.tf` with a dedicated state bucket and DynamoDB lock table before team use.

## Security defaults

- Private API endpoint by default (`endpoint_public_access = false`)
- IMDSv2 required on nodes (launch template)
- Encrypted EBS root volumes
- Control plane logging enabled
- Optional KMS envelope encryption for Kubernetes secrets

## Modules

| Module | Purpose |
|--------|---------|
| `modules/eks` | EKS cluster, cluster IAM role, security group, OIDC provider |
| `modules/node-group` | Managed node group, worker IAM, launch template |
| `modules/addons` | EKS managed addons |
| `modules/irsa` | Federated IAM roles for Kubernetes service accounts |

## CI

GitHub Actions workflow (`.github/workflows/ci.yml`) runs `terraform fmt`, `validate`, `tflint`, `tfsec`, and `shellcheck` on scripts.

## Makefile targets

| Target | Description |
|--------|-------------|
| `init` | `terraform init` |
| `plan` | Plan with `terraform.tfvars` |
| `apply` | Apply changes |
| `kubeconfig` | Merge cluster credentials |
| `validate-cluster` | Wait for Ready nodes and healthy kube-system pods |

## License

MIT
