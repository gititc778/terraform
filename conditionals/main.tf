#############################
#vm size condition
#############################


provider "azurerm" {
  features {}
  subscription_id = "3a72be92-287b-4f1e-840a-5e3e71100139"

}

variable "environment" {
  default = "dev"
}

resource "azurerm_linux_virtual_machine" "vm" {
  name                = "vm01"
  resource_group_name = "trainingAzure"
  location            = "eastus"
  size                = var.environment == "prod" ? "Standard_B4ms" : "Standard_B1s"
  admin_username      = "azureuser"
  disable_password_authentication = false
  admin_password      = "Str0ngP@ssword123!"

  network_interface_ids = [azurerm_network_interface.nic.id]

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


#############################
#Storage account fw 
#############################

variable "enable_firewall" {
  type    = bool
  default = false
}

resource "azurerm_storage_account" "sa" {
  name                 = "examplestorage123"
  resource_group_name  = "trainingAzure"
  location             = "eastus"
  account_tier         = "Standard"
  account_replication_type = "LRS"

  network_rules {
    default_action             = var.enable_firewall ? "Deny" : "Allow"  #If enable_firewall = true → default_action = "Deny" → block all traffic by default except allowed IPs.
    bypass                     = ["AzureServices"]
    ip_rules                   = var.enable_firewall ? ["10.0.0.0/24"] : []
  }
}


