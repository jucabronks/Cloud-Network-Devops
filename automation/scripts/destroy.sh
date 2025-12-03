#!/bin/bash

# This script automates the destruction of cloud resources.

set -e

# Define the environment (dev or prod)
ENVIRONMENT=$1

if [ -z "$ENVIRONMENT" ]; then
  echo "Usage: $0 <environment>"
  exit 1
fi

# Navigate to the Terraform environment directory
cd ../infra/terraform/environments/$ENVIRONMENT

# Run Terraform destroy
terraform init
terraform destroy -auto-approve

echo "Destruction of resources in the $ENVIRONMENT environment completed."