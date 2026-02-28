# End-to-End DevOps Starter (GitHub + Terraform + EKS + GitOps)

This repository contains a starter blueprint for deploying an application on AWS using:

- GitHub Actions for CI/CD
- Terraform for infrastructure provisioning
- Amazon EKS for Kubernetes runtime
- Amazon ECR for container registry
- Argo CD compatible GitOps manifests

## Repository layout

- `app/`: sample app placeholder with Dockerfile
- `infra/`: Terraform modules and environment composition
- `gitops/`: Kubernetes manifests (base + overlays)
- `.github/workflows/`: CI and Terraform validation workflows

## Quick start

1. Configure AWS auth in GitHub using OIDC and set `AWS_ROLE_ARN` and `AWS_REGION` secrets.
2. Run Terraform from `infra/envs/dev`:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
3. Push application image to ECR via CI workflow.
4. Point Argo CD to `gitops/apps/sample-app/overlays/dev`.

## Notes

- Replace placeholder CIDRs, cluster sizing, and sample manifests for production.
- Add remote backend (S3 + DynamoDB) before team usage.
