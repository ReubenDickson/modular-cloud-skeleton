# PrimeStack: Terraform Multi-Cloud Skeleton

PrimeStack is a modular, cloud-agnostic Infrastructure-as-Code (IaC) framework built with Terraform. It supports deployments to AWS, Azure, and GCP with environment abstraction, reusable modules, and scalable infrastructure patterns.

## 🌍 Supported Cloud Providers

- Amazon Web Services (AWS)
- Microsoft Azure
- Google Cloud Platform (GCP)

## 🧱 Modular Components

Each core resource is broken into modules with provider-specific implementations.

- `network`: VPC, Subnets, Routing
- `compute`: EC2, Azure VMs, GCP Compute Engine
- `storage`: S3, Azure Storage, GCS Buckets
- `kubernetes`: EKS, AKS, GKE

## 📁 Directory Structure

primestack/
├── main.tf
├── variables.tf
├── terraform.tfvars
├── README.md
├── modules/
│   ├── compute/
│   │   ├── aws/main.tf
│   │   ├── azure/main.tf
│   │   └── gcp/main.tf
│   ├── network/
│   │   ├── aws/main.tf
│   │   ├── azure/main.tf
│   │   └── gcp/main.tf
│   ├── storage/
│   │   ├── aws/main.tf
│   │   ├── azure/main.tf
│   │   └── gcp/main.tf
│   └── kubernetes/
│       ├── aws/main.tf
│       ├── azure/main.tf
│       └── gcp/main.tf
└── environments/
    ├── dev/
    ├── staging/
    └── prod/

## ⚙️ Usage

### 1. Initialize Terraform

```bash
terraform init