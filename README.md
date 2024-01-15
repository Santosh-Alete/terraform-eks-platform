# 🚀 Terraform EKS Platform

Production-ready AWS EKS cluster provisioning using Terraform modules. Deploy a fully configured Kubernetes platform in under 30 minutes.

## Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         AWS Account                              │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │                        VPC                                 │  │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐       │  │
│  │  │  Public AZ-a│  │  Public AZ-b│  │  Public AZ-c│       │  │
│  │  │  (NAT, ALB) │  │  (NAT, ALB) │  │  (NAT, ALB) │       │  │
│  │  └─────────────┘  └─────────────┘  └─────────────┘       │  │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐       │  │
│  │  │ Private AZ-a│  │ Private AZ-b│  │ Private AZ-c│       │  │
│  │  │  (EKS Nodes)│  │  (EKS Nodes)│  │  (EKS Nodes)│       │  │
│  │  └─────────────┘  └─────────────┘  └─────────────┘       │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                  │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │                    EKS Cluster                             │  │
│  │  ┌──────────┐  ┌──────────┐  ┌────────────────────────┐  │  │
│  │  │ Managed  │  │ Karpenter│  │      Add-ons            │  │  │
│  │  │ Node Grp │  │ Nodes    │  │  CoreDNS, VPC CNI,     │  │  │
│  │  │ (system) │  │ (workload│  │  kube-proxy, ALB ctrl,  │  │  │
│  │  │          │  │  scaling)│  │  metrics-server         │  │  │
│  │  └──────────┘  └──────────┘  └────────────────────────┘  │  │
│  └───────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
```

## Features

- **Production-Ready EKS** — Private endpoint, envelope encryption, OIDC provider, managed node groups
- **Karpenter Integration** — Cost-efficient node provisioning with spot diversification and right-sized instances
- **IRSA (IAM Roles for Service Accounts)** — Pod-level IAM with zero node-level permissions
- **VPC CNI with Prefix Delegation** — Scalable pod networking without IP exhaustion
- **EKS Add-ons as Code** — CoreDNS, VPC CNI, kube-proxy, ALB controller managed via Terraform
- **Multi-Environment** — Terragrunt-based DRY configurations for dev/staging/prod
- **Security First** — Private subnets, security groups, KMS encryption, audit logging

## Impact

| Metric | Before | After |
|--------|--------|-------|
| Cluster provisioning time | 3-5 days | < 30 minutes |
| Configuration drift | Frequent | Zero (IaC enforced) |
| Node scaling response | 3-5 minutes | 15-30 seconds (Karpenter) |
| Compute cost | Baseline | -30% (spot + rightsizing) |

## Quick Start

```bash
# Clone
git clone https://github.com/Santosh-Alete/terraform-eks-platform.git
cd terraform-eks-platform/terraform/environments/dev

# Initialize and deploy
terragrunt init
terragrunt plan
terragrunt apply

# Update kubeconfig
aws eks update-kubeconfig --name dev-eks-cluster --region us-east-1
```

## Module Structure

```
terraform/
├── modules/
│   ├── vpc/          # VPC, subnets, NAT, flow logs
│   ├── eks/          # EKS cluster, node groups, Karpenter, IRSA
│   └── addons/       # EKS add-ons and controllers
├── environments/
│   ├── dev/          # Dev environment config
│   └── prod/         # Prod environment config
├── provider.tf
├── versions.tf
├── variables.tf
└── outputs.tf
```

## Requirements

| Tool | Version |
|------|---------|
| Terraform | >= 1.5.0 |
| Terragrunt | >= 0.50.0 |
| AWS Provider | ~> 5.40 |
| kubectl | >= 1.28 |
| AWS CLI | >= 2.0 |

## Configuration

Key variables (see `variables.tf` for full list):

| Variable | Description | Default |
|----------|-------------|---------|
| `cluster_name` | EKS cluster name | — |
| `cluster_version` | Kubernetes version | `1.29` |
| `vpc_cidr` | VPC CIDR block | `10.0.0.0/16` |
| `environment` | Environment name | — |
| `enable_karpenter` | Enable Karpenter | `true` |
| `node_instance_types` | Managed node group types | `["m6i.large", "m6i.xlarge"]` |

## Author

**Santosh Alete** — [GitHub](https://github.com/Santosh-Alete) | [LinkedIn](https://linkedin.com/in/santosh-alete-09260a27b/) | [Portfolio](https://santosh-alete.github.io)
