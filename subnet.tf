resource "azurerm_resource_group" "rg2" {
      
    for_each = {
      "rg1" = "West Europe"
      "rg2" = "West Europe"
      "rg3" = "West Europe"

    }

  name = each.key
  location = each.value
}