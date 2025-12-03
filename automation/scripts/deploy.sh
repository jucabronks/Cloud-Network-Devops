#!/bin/bash

# This script automates the deployment of cloud resources using Terraform, Ansible, and Pulumi.

set -e

# Define environment
ENVIRONMENT=${1:-dev}

# Function to deploy using Terraform
deploy_terraform() {
    echo "Deploying Terraform resources for the $ENVIRONMENT environment..."
    cd infra/terraform/environments/$ENVIRONMENT
    terraform init
    terraform apply -auto-approve
}

# Function to deploy using Ansible
deploy_ansible() {
    echo "Deploying Ansible playbook..."
    cd infra/ansible/playbooks
    ansible-playbook site.yml -i ../inventory/$ENVIRONMENT
}

# Function to deploy using Pulumi
deploy_pulumi() {
    echo "Deploying Pulumi resources..."
    cd infra/pulumi
    pulumi up --yes
}

# Main deployment process
deploy_terraform
deploy_ansible
deploy_pulumi

echo "Deployment completed successfully."