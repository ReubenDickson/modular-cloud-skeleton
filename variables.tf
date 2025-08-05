variable "cloud_provider" {
    description = "Cloud provider to use: aws | azure | gcp"
    type = string
    default = "aws"
}

variable "environment" {
    description = "Environment: dev | stagging | prod"
    type = string
    default = "dev"
}

variable "aws_region" {
    default = "us-east-1"
}

variable "azure_location" {
    default = "East US"
}

variable "gcp_projcet" {
    default = "my-gcp-project"
}

variable "gcp_region" {
    default = "us-central"
}