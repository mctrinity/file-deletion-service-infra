# Azure Bootstrap Configuration

This configuration creates the Azure resources required for storing Terraform state for the Azure infrastructure.

## Resources Created

- **Resource Group**: Container for all bootstrap resources
- **Storage Account**: For storing Terraform state files
- **Blob Container**: Specific container for state files
- **Versioning**: Enabled for state history

## Usage

1. **Deploy the bootstrap infrastructure:**

```bash
cd bootstrap/azure
terraform init
terraform apply
```

2. **Note the outputs** (especially storage account name and access key) for use in the main Azure configuration.

3. **The main Azure infrastructure** can then use this storage account for remote state storage.

## Variables

- `azure_location`: Azure location (default: eastus)
- `resource_group_name`: Resource group name (default: file-deletion-rg)
- `storage_account_name`: Storage account name (default: filedeletiontfstate)
- `container_name`: Blob container name (default: tfstate)

## Important Notes

- These resources must be created **before** deploying the main Azure infrastructure
- The storage account name must be globally unique
- Keep the state file for this bootstrap configuration locally (don't use remote state)
- You'll need the storage account access key for the main configuration's backend