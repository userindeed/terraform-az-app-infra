# https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/function_app_flex_consumption
# https://github.com/Azure-Samples/functions-quickstart-javascript-azd

# Configure the Azure provider
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.47.0"
    }
  }

  required_version = ">= 1.13.3"
}

provider "azurerm" {
  features {}
}

# Create a resource group
resource "azurerm_resource_group" "app_resource_group" {
  name     = var.resource_group_name
  location = "North Europe"
}

# Create NSG

# Create vnet
resource "azurerm_virtual_network" "app_vnet" {
    name                = var.azurerm_vnet_name
    location            = azurerm_resource_group.app_resource_group.location
    resource_group_name = azurerm_resource_group.app_resource_group.name
    address_space       = ["10.110.0.0/16"]
    dns_servers         = ["10.110.0.4", "10.110.0.5"]

    subnet {
    name             = "app_gw-subnet"
    address_prefixes = ["10.110.1.0/28"]
    }

    subnet {
    name             = "manage-subnet"
    address_prefixes = ["10.110.2.0/24"]
    }

    tags = {
        environment = "Production"
    }
}