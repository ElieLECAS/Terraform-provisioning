terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0" # Utilise une version stable de la branche 3.x
    }
  }
}

provider "azurerm" {
  features {} # Ce bloc est obligatoire pour le provider Azure
}