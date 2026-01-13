resource "azurerm_storage_account" "st" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS" # Option la moins chère
}

resource "azurerm_storage_container" "container" {
  name                  = "data-raw"
  storage_account_name  = azurerm_storage_account.st.name
  container_access_type = "private"
}