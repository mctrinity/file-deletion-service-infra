variable "azure_location" {
  description = "Azure location for the resource group and storage account"
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Name of the resource group for Terraform state"
  type        = string
  default     = "file-deletion-rg"
}

variable "storage_account_name" {
  description = "Name of the storage account for Terraform state (must be globally unique)"
  type        = string
  default     = "filedeletiontfstate"
}

variable "container_name" {
  description = "Name of the blob container for Terraform state"
  type        = string
  default     = "tfstate"
}