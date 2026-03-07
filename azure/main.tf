# Register only the Azure Resource Providers this lab needs
# Explicit registration — we register what we use, nothing more
resource "azurerm_resource_provider_registration" "network" {
  name = "Microsoft.Network"
}

resource "azurerm_resource_provider_registration" "storage" {
  name = "Microsoft.Storage"
}

resource "azurerm_resource_provider_registration" "compute" {
  name = "Microsoft.Compute"
}

# Resource Group
resource "azurerm_resource_group" "core" {
  name     = "${var.prefix}-${var.environment}-az-rg-core"
  location = var.location

  tags = {
    environment = var.environment
    managed_by  = "terraform"
    owner       = "shawn-baecker"
  }
}

# Virtual Network
resource "azurerm_virtual_network" "main" {
  name                = "${var.prefix}-${var.environment}-az-vnet-main"
  location            = azurerm_resource_group.core.location
  resource_group_name = azurerm_resource_group.core.name
  address_space       = ["10.0.0.0/16"]

  tags = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

# Subnet
resource "azurerm_subnet" "main" {
  name                 = "${var.prefix}-${var.environment}-az-snet-main"
  resource_group_name  = azurerm_resource_group.core.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.0.1.0/24"]
}

# Network Security Group
resource "azurerm_network_security_group" "main" {
  name                = "${var.prefix}-${var.environment}-az-nsg-main"
  location            = azurerm_resource_group.core.location
  resource_group_name = azurerm_resource_group.core.name

  tags = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

# Associate NSG with Subnet
resource "azurerm_subnet_network_security_group_association" "main" {
  subnet_id                 = azurerm_subnet.main.id
  network_security_group_id = azurerm_network_security_group.main.id
}