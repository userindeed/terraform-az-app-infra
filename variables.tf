variable "resource_group_name" {
   type = string
   default = "rg-app"
}

variable "azurerm_vnet_name"  {
    type = string
    default = "app-network"
}

variable "Virtual_subnet" {
    type = string
    default = "bastion-subnet"
}