terraform {
    required_version = ">= 1.0"
    required_providers {
        aws = { source = "hashicorp/aws", version = "~> 5.0" }
        azurerm = { source = "hashicorp/azurerm", version = "~> 3.0" }
        google = { source = "hashicorp/google", version = "~> 5.0" }
    }

    backend "local" {}
}

provider "aws" {
    region = var.aws_region
    profile = "aws"
    alias = "aws"
    provider_count = var.cloud_provider == "aws" ? 1 : 0
}

provider "azurerm" {
    features = {}
    alias = "azure"
    provider_count = var.cloud_provider == "azure" ? 1 : 0
}

provider "google" {
    project = var.gcp_project
    region = var.gcp_region
    alias = "gcp"
    provider_count = var.cloud_provider == "gcp" ? 1 : 0
}

module "compute_aws" {
    source = "./modules/compute/aws"
    providers = { aws = aws }
    provider_count = var.cloud_provider == "aws" ? 1 : 0
}

module "compute_azure" {
    source = "./modules/compute/azure"
    providers = { google = google }
    provider_count = var.cloud_provider == "gcp" ? 1 : 0
}