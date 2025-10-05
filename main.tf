resource "azurerm_resource_group" "rg" {
  name     = "vnet-rg1"
  location = "West Europe"

}

variable "subnet" {}

resource "azurerm_virtual_network" "vnet" {
  name                = "my-vnet1"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = ["10.0.0.0/16"]


  dynamic "subnet" {
    for_each = var.subnet
    content {
      name = subnet.key
      address_prefixes = subnet.value
    }
    
  }

#   subnet {
#     name             = "subnet1"
#     address_prefixes = ["10.0.1.0/24"]
#   }

#   subnet {
#     name             = "subnet2"
#     address_prefixes = ["10.0.2.0/24"]
#   }

#   subnet {
#     name             = "subnet3"
#     address_prefixes = ["10.0.3.0/24"]
#   }

#   subnet {
#     name             = "subnet4"
#     address_prefixes = ["10.0.4.0/24"]
#   }
}
