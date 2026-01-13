# Storage Account - Configuration optimisée pour économiser les crédits
# account_tier = "Standard" (pas "Premium" pour réduire les coûts)
# account_replication_type = "LRS" (Locally Redundant Storage = option la moins chère)
# Coût estimé: ~0.02€/Go/mois (France Central)
resource "azurerm_storage_account" "st" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"  # Pas "Premium" pour économiser
  account_replication_type = "LRS"       # Locally Redundant Storage = option la moins chère
}

resource "azurerm_storage_container" "container" {
  name                  = "data-raw"
  storage_account_name  = azurerm_storage_account.st.name
  container_access_type = "private"
}