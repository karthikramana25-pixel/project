
# three-tier-eks-devops-project

Production-grade demo project to deploy a three-tier application on AWS EKS using Terraform, GitHub Actions, ArgoCD (GitOps), and Prometheus/Grafana monitoring.

## Architecture
- **Infrastructure (Terraform)**: VPC, EKS, RDS (MySQL), ALB, IAM, S3 backend for state
- **Kubernetes**: frontend, backend, database (RDS) connectivity via service & ingress
- **CI/CD**: GitHub Actions to build/push Docker images
- **GitOps**: ArgoCD syncs k8s manifests from repo to EKS cluster
- **Monitoring**: Prometheus & Grafana + EFK for logs (optional)

## Repo Layout
See tree structure in the repository root.

## Quickstart (DEV)
1. Configure AWS credentials (AWS CLI or GitHub Actions secrets)
2. Configure Terraform backend S3 bucket & DynamoDB table for state locking
3. Deploy infra (terraform envs/dev): `terraform init` -> `terraform apply`
4. Build and push Docker images (GitHub Actions will handle this in CI)
5. Install ArgoCD on EKS and create Application pointing to `k8s-manifests/`
6. Monitor metrics in Grafana

> This is sample code. Replace placeholders (account IDs, region, domain names, secrets) before production use.
