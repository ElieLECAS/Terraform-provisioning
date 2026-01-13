variable "resource_group_name" {
  type        = string
  description = "Nom du groupe de ressources Azure"
}

variable "location" {
  type        = string
  description = "Région Azure où déployer la Web App"
}

variable "app_name" {
  type        = string
  description = "Nom de l'application (sera utilisé pour le nom de la Web App)"
}

variable "app_service_plan_sku" {
  type        = string
  description = "SKU du plan App Service (Basic B1 = 1 vCPU, 1.75 Go RAM pour économiser les crédits)"
  default     = "B1"  # Basic B1 = 1 vCPU, 1.75 Go RAM - option économique
}
