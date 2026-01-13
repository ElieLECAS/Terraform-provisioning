variable "resource_group_name" { type = string }
variable "location"            { type = string }
variable "prefix"              { type = string }
variable "vm_size" {
  type        = string
  description = "Taille de la VM Azure. Standard_B1s = 1 vCPU, 1 Go RAM (recommandé pour économiser les crédits)"
  default     = "Standard_B1s"
}