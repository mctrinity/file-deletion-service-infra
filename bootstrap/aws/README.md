# AWS Bootstrap Configuration

This configuration creates the S3 bucket required for storing Terraform state for the AWS infrastructure.

## Resources Created

- **S3 Bucket**: For storing Terraform state files
- **Bucket Versioning**: Enabled for state history
- **Server-Side Encryption**: AES256 encryption for state files
- **Public Access Block**: Prevents accidental public exposure

## Usage

1. **Deploy the bootstrap infrastructure:**

```bash
cd bootstrap/aws
terraform init
terraform apply
```

2. **Note the outputs** (especially the bucket name) for use in the main AWS configuration.

3. **The main AWS infrastructure** can then use this bucket for remote state storage.

## Variables

- `aws_region`: AWS region (default: us-east-1)
- `bucket_name`: S3 bucket name (default: file-deletion-terraform-state)

## Important Notes

- This bucket must be created **before** deploying the main AWS infrastructure
- The bucket name must be globally unique
- Keep the state file for this bootstrap configuration locally (don't use remote state)