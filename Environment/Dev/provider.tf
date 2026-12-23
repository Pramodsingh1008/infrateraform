terraform {
  required_providers {
    azurerm = {
        version = "5.1"
        source = "hashicorp/azurerm"
    }
  }
  # backend "azurerm" {
  #   resource_group_name = "backend-rg"
  #   storage_account_name = "backend-storage"
  #   container_name = "backend-container"
  #   key = "dev.tfstate"
  }
# }

provider "azurerm" {
    features {
      
    }
  
}