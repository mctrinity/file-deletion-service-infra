# File Deletion Service Infrastructure

This repository contains Terraform configurations for deploying a file deletion service across AWS and Azure cloud platforms.

## Directory Structure

```
├── bootstrap/          # Bootstrap configurations for state storage
│   ├── aws/           # AWS bootstrap (S3 bucket for Terraform state)
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── README.md
│   ├── azure/         # Azure bootstrap (Storage Account for Terraform state)
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── README.md
│   └── README.md      # Bootstrap documentation
├── aws/               # AWS infrastructure
│   ├── backend.tf     # Remote state configuration
│   ├── main.tf        # Main AWS resources
│   ├── ecs.tf         # ECS configuration (empty)
│   ├── provider.tf    # AWS provider configuration
│   ├── variables.tf   # AWS variables
│   └── outputs.tf     # AWS outputs
└── azure/             # Azure infrastructure
    ├── backend.tf     # Remote state configuration
    ├── main.tf        # Main Azure resources
    ├── aks.tf         # AKS configuration (empty)
    ├── provider.tf    # Azure provider configuration
    ├── variables.tf   # Azure variables
    └── outputs.tf     # Azure outputs
```

## Deployment Order

### 1. Bootstrap (Deploy First)

The bootstrap configurations create the remote state storage for AWS and/or Azure. Each cloud provider has its own bootstrap directory to avoid conflicts.

**AWS Bootstrap:**
- S3 bucket: `file-deletion-terraform-state`
- Bucket versioning enabled
- Server-side encryption
- Public access blocked

**Azure Bootstrap:**
- Resource Group: `file-deletion-rg`
- Storage Account: `filedeletiontfstate`
- Container: `tfstate`
- Versioning enabled

```bash
# Deploy AWS bootstrap (if using AWS)
cd bootstrap/aws
terraform init
terraform apply

# Deploy Azure bootstrap (if using Azure)
cd bootstrap/azure
terraform init
terraform apply
```

### 2. Main Infrastructure

After bootstrap is deployed, you can deploy the main infrastructure:

**AWS Infrastructure:**
- Application S3 bucket for file testing
- (ECS configuration to be added)

**Azure Infrastructure:**
- Application Storage Account for file testing
- (AKS configuration to be added)

```bash
# Deploy AWS infrastructure
cd aws
terraform init
terraform apply

# Deploy Azure infrastructure
cd azure
terraform init
terraform apply
```

## Key Features

- **No Resource Duplication**: State storage is handled by bootstrap only
- **Secure State Storage**: Encryption and versioning enabled
- **Modular Design**: Separate configurations for AWS and Azure
- **Consistent Naming**: Standardized resource naming across platforms
- **Environment Tagging**: Proper resource tagging for management

## Variables

### AWS Variables
- `aws_region`: AWS region (default: us-east-1)
- `s3_bucket_name`: App S3 bucket name (default: file-deletion-app-bucket)
- `eks_cluster_name`: EKS cluster name (default: file-deletion-eks)
- `eks_node_group_size`: EKS node group size (default: 2)

### Azure Variables
- `azure_location`: Azure location (default: eastus)
- `resource_group_name`: Resource group name (default: file-deletion-rg)
- `tfstate_storage_account_name`: State storage account name (default: filedeletiontfstate)
- `app_storage_account_name`: App storage account name (default: filedeletionappacct)

## Security Considerations

- All storage resources have public access blocked/disabled
- Terraform state is encrypted at rest
- Resource access is limited to private containers/buckets
- Appropriate IAM/RBAC policies should be applied (to be implemented)

## Next Steps

1. Implement ECS configuration in `aws/ecs.tf`
2. Implement AKS configuration in `azure/aks.tf`
3. Add IAM roles and policies for AWS
4. Add RBAC and service principals for Azure
5. Add monitoring and logging configurations