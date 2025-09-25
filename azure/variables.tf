variable "azure_location" {
  description = "Azure region to deploy resources"
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Resource group name (created by bootstrap)"
  type        = string
  default     = "file-deletion-rg"
}

variable "tfstate_storage_account_name" {
  description = "Terraform state storage account name (created by bootstrap)"
  type        = string
  default     = "filedeletiontfstate"
}

variable "app_storage_account_name" {
  description = "Azure Storage account name for app files (must be unique)"
  type        = string
  default     = "filedeletionappacct"
}
