provider "azurerm" {
  features {}
  subscription_id = "3a72be92-287b-4f1e-840a-5e3e71100139"

}

resource "azurerm_virtual_network" "vnet" {
  name                = "de01102025_delete"
  resource_group_name = "trainingAzure"
  location = "eastus"
  address_space = [ "10.0.1.0/24" ]


}


resource "azurerm_storage_account" "sa" {
  name                = "airlinedatalake"  
  resource_group_name = "de01102025_training"      
  location            = "eastus"              
  account_tier        = "Standard"             
  account_replication_type = "LRS"            
}

