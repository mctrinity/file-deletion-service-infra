# Bootstrap Configurations

This directory contains the bootstrap Terraform configurations that create the remote state storage for both AWS and Azure infrastructures.

## Directory Structure

```
bootstrap/
├── aws/                 # AWS bootstrap (S3 bucket for state)
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── README.md
└── azure/               # Azure bootstrap (Storage Account for state)
    ├── main.tf
    ├── variables.tf
    ├── outputs.tf
    └── README.md
```

## Purpose

The bootstrap configurations solve the "chicken and egg" problem of Terraform state storage:
- You need somewhere to store your Terraform state
- But you need Terraform to create that storage location
- Bootstrap uses **local state** to create the remote state storage resources

## Deployment Order

1. **Deploy AWS Bootstrap** (if using AWS):
   ```bash
   cd bootstrap/aws
   terraform init
   terraform apply
   ```

2. **Deploy Azure Bootstrap** (if using Azure):
   ```bash
   cd bootstrap/azure
   terraform init
   terraform apply
   ```

3. **Deploy Main Infrastructure** (uses remote state from bootstrap):
   ```bash
   cd aws  # or azure
   terraform init
   terraform apply
   ```

## Key Benefits of This Approach

- ✅ **Separated Concerns**: Each cloud provider has its own bootstrap
- ✅ **No Conflicts**: AWS and Azure can be deployed independently
- ✅ **Clean State Management**: Bootstrap uses local state, main infra uses remote state
- ✅ **Flexible Deployment**: Deploy one or both cloud providers as needed

## Important Notes

- Bootstrap configurations use **local state** (stored in `terraform.tfstate`)
- Keep the bootstrap state files safe - they're needed to manage/destroy the state storage
- Bootstrap must be deployed before the main infrastructure
- Each bootstrap is independent - you can deploy only the ones you need