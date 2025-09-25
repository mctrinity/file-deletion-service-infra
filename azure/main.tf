# Reference the resource group created by bootstrap
data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

# Reference the state storage account created by bootstrap
data "azurerm_storage_account" "tfstate" {
  name                = var.tfstate_storage_account_name
  resource_group_name = data.azurerm_resource_group.rg.name
}

# Storage account + container for app test files
resource "azurerm_storage_account" "app" {
  name                     = var.app_storage_account_name
  resource_group_name      = data.azurerm_resource_group.rg.name
  location                 = data.azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  allow_nested_items_to_be_public = false

  tags = {
    Environment = "test"
    Purpose     = "file-deletion-testing"
  }
}

resource "azurerm_storage_container" "appfiles" {
  name                  = "appfiles"
  storage_account_name  = azurerm_storage_account.app.name
  container_access_type = "private"
}
