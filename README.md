# ALZ Platform DevOps — CI/CD Pipelines

![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-Multi--Stage_YAML-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)
![DevSecOps](https://img.shields.io/badge/DevSecOps-Policy_%26_Drift_Detection-10B981?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-10B981?style=for-the-badge)

Reusable multi-stage CI/CD pipelines for the **Platform DevOps Team** automating **Subscription Provisioning**, **Role Provisioning**, **Policy Deployment**, and **Platform Deployment** across the Azure Landing Zone.

## Pipeline Architecture

```mermaid
flowchart LR
    V["1. Validate (fmt & validate)"] --> S["2. Security Scan (tfsec / Checkov)"]
    S --> C["3. Cost Estimation (Infracost)"]
    C --> A["4. Apply (Subscription, Role, Policy, Platform)"]
    A --> D["5. Scheduled Drift Detection"]
```

## Repository Structure

```text
alz-platform-devops-pipelines/
├── .github/
│   └── workflows/
│       └── alz-platform-deploy.yml
├── scripts/
│   └── validate-policies.ps1
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

1. Configure `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, and `AZURE_SUBSCRIPTION_ID` in GitHub Repository Secrets (OIDC Federated Identity).
2. Trigger `pipelines/alz-platform-deploy.yml` via `workflow_dispatch` or pull request.

