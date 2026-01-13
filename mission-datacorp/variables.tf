variable "location" {
  description = "La région Azure où déployer les ressources"
  type        = string
  default     = "West Europe"
}

variable "rg_name" {
  description = "Le nom de ton groupe de ressources personnalisé"
  type        = string
  default     = "elecasRG"
}

variable "suffixe" {
  description = "Un suffixe unique (ex: votre nom) pour rendre les noms de ressources globaux uniques"
  type        = string
  default     = "elecas"
}