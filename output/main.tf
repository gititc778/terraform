provider "azurerm" {
  features {}
  subscription_id = "3a72be92-287b-4f1e-840a-5e3e71100139"

}

output "resource_group_id" {
  value       = azurerm_resource_group.rg1.id
  description = "The ID of the Resource Group"
}

output "resource_group_name" {
  value       = azurerm_resource_group.rg1.name
  description = "The name of the Resource Group"
}

output "resource_group_location" {
  value       = azurerm_resource_group.rg1.location
  description = "The location of the Resource Group"
}

resource "azurerm_resource_group" "rg1" {
  name     = "rg-demo"
  location = "East US"
}
