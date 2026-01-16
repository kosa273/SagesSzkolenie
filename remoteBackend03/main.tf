  terraform {
    required_providers {
      azurerm = {
        source  = "hashicorp/azurerm"
        version = "~>4.5"
      }
    }
    backend "azurerm" {
        resource_group_name  = "tfstate-rk02"
        storage_account_name = "tfstateterk02"
        container_name       = "tfstate3"
        key                  = "terraform.tfstate"
    }
  
  }

#--------------------------------------- PROVIDER ----------------------------------------------------------#
provider "azurerm" {
  features {}
  subscription_id = "8dac1cb1-7130-4137-a400-92c8b6c10bd9"
}

#--------------------------------------- RESOURCE ----------------------------------------------------------#
resource "azurerm_resource_group" "resource-from-remote-backend" {
  name     = "terraform-rg-remotebackend-rafal"
  location = "westeurope"
}