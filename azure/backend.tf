terraform {
  backend "azurerm" {
    resource_group_name   = "file-deletion-rg"
    storage_account_name  = "filedeletiontfstate"
    container_name        = "tfstate"
    key                   = "azure/terraform.tfstate"
  }
}
