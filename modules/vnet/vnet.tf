variable "vnet_name" {}
variable "address_space" {}
variable "rg_name" {}
variable "location" {}



resource "azurerm_virtual_network" "this" {
  name                = var.vnet_name
  resource_group_name = var.rg_name
  location            = var.location
  address_space       = var.address_space

  tags = {
    environment = "Terraform"
  }
}