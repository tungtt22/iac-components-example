terraform {
  backend "azurerm" {
    resource_group_name  = "iac4024-general-rg"
    storage_account_name = "iac4024tfstatesa"
    container_name       = "tfstates"
    key                  = "dev-example-provision-vnet"
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 2.5.0"
    }
    azuread = {
      source = "hashicorp/azuread"
    }
  }
  required_version = ">= 1.0.0"
}

provider "azurerm" {
  skip_provider_registration = "true"
  features {}
}

