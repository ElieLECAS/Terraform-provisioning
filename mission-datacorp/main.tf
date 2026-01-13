# Utiliser le groupe de ressources existant au lieu d'en créer un nouveau
data "azurerm_resource_group" "rg" {
  name = var.rg_name
}

module "virtual_machine" {
  source              = "./modules/vm"
  resource_group_name = data.azurerm_resource_group.rg.name
  location            = data.azurerm_resource_group.rg.location
  prefix              = "test-data"
}

module "storage" {
  source               = "./modules/storage"
  resource_group_name  = data.azurerm_resource_group.rg.name
  location             = data.azurerm_resource_group.rg.location
  # Le nom du stockage doit être unique au MONDE et sans caractères spéciaux
  storage_account_name = "stdatacorp${lower(var.suffixe)}" 
}