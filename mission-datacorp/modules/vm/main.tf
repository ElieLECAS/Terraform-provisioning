# 1. Réseau Virtuel
resource "azurerm_virtual_network" "vnet" {
  name                = "${var.prefix}-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = var.location
  resource_group_name = var.resource_group_name
}

# 2. Sous-réseau
resource "azurerm_subnet" "subnet" {
  name                 = "internal"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.2.0/24"]
}

# 3. Carte Réseau (NIC)
resource "azurerm_network_interface" "nic" {
  name                = "${var.prefix}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
  }
}

# 4. La Machine Virtuelle (Linux Standard_B1s = très peu coûteux)
# Standard_B1s = 1 vCPU, 1 Go RAM (taille minimale pour économiser les crédits)
# Spécifications Standard_B1s:
#   - vCPU: 1
#   - RAM: 1 Go
#   - Stockage temporaire: 4 Go
#   - Coût estimé: ~4-5€/mois (France Central)
# Alternative: Standard_B1ms = 1 vCPU, 2 Go RAM (si besoin de plus de mémoire)
resource "azurerm_linux_virtual_machine" "vm" {
  name                = "${var.prefix}-vm"
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.vm_size  # Par défaut: Standard_B1s = 1 vCPU, 1 Go RAM - Taille minimale pour économiser les crédits Azure
  admin_username      = "adminuser"
  network_interface_ids = [
    azurerm_network_interface.nic.id,
  ]

  admin_password                  = "P@ssw0rd1234!" # Pour le test
  disable_password_authentication = false

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}