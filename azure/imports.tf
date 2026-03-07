# imports.tf
# Resources that pre-existed in Azure and are being adopted into Terraform state
# These providers are automatically registered by Azure on new subscriptions

import {
  id = "/subscriptions/1cb7bbd4-c915-4dd2-b9e4-4d2bd5f0d70c/providers/Microsoft.Network"
  to = azurerm_resource_provider_registration.network
}

import {
  id = "/subscriptions/1cb7bbd4-c915-4dd2-b9e4-4d2bd5f0d70c/providers/Microsoft.Storage"
  to = azurerm_resource_provider_registration.storage
}

import {
  id = "/subscriptions/1cb7bbd4-c915-4dd2-b9e4-4d2bd5f0d70c/providers/Microsoft.Compute"
  to = azurerm_resource_provider_registration.compute
}