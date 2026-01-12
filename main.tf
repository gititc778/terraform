provider "azurerm" {
  features {}
  subscription_id = "3a72be92-287b-4f1e-840a-5e3e71100139"

}

resource "azurerm_resource_group" "rg1" {
  name     = "rg-demo"
  location = "East US"
  tags = {
    environment = "dev"
    owner       = "terraform"
  }
}

module "vnet1" {
  source        = "./modules/vnet"
  vnet_name     = "demo-vnet"
  address_space = ["10.1.0.0/16"]  
  rg_name = azurerm_resource_group.rg1.name
  location = azurerm_resource_group.rg1.location
  
}

module "storage" {
  source = "./modules/storage"
  storage_account_name = "demosac1"
  location = azurerm_resource_group.rg1.location
  rg_name = azurerm_resource_group.rg1.name
  replication_type = "LRS"
  account_tier = "Standard"


  
}