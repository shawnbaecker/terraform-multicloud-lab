output "resource_group_name" {
  description = "Name of the core resource group"
  value       = azurerm_resource_group.core.name
}

output "vnet_name" {
  description = "Name of the virtual network"
  value       = azurerm_virtual_network.main.name
}

output "vnet_address_space" {
  description = "Address space of the virtual network"
  value       = azurerm_virtual_network.main.address_space
}

output "subnet_name" {
  description = "Name of the main subnet"
  value       = azurerm_subnet.main.name
}