# Module App Service - Web App pour exposer des APIs ou dashboards
# Configuration optimisée pour économiser les crédits Azure

# 1. App Service Plan (plan d'hébergement)
# Basic B1 = 1 vCPU, 1.75 Go RAM - option économique
# Coût estimé: ~10-12€/mois (France Central)
resource "azurerm_service_plan" "asp" {
  name                = "${var.app_name}-asp"
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = var.app_service_plan_sku  # B1 = Basic tier, 1 vCPU, 1.75 Go RAM
}

# 2. Web App (App Service)
# Application web vide pour l'instant, servira de base pour déployer des APIs/dashboards
resource "azurerm_linux_web_app" "webapp" {
  name                = "${var.app_name}-webapp"
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.asp.id

  # Configuration Linux avec stack Python (peut être changé selon vos besoins)
  site_config {
    application_stack {
      python_version = "3.11"  # Stack Python par défaut, peut être changé
    }
  }

  # Configuration des logs - valeurs minimales pour économiser
  logs {
    application_logs {
      file_system_level = "Off"  # Désactiver les logs applicatifs
    }
    http_logs {
      file_system {
        retention_in_days = 0      # Pas de rétention
        retention_in_mb   = 25     # Minimum requis par Azure (25-100 MB)
      }
    }
  }
}
