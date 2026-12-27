resource "azurerm_virtual_network" "vnets" {
  for_each = var.vnets

  name                = each.value.vnet_name
  address_space       = each.value.address_space
  location            = var.rgs[each.value.rg_key].location
  resource_group_name = var.rgs[each.value.rg_key].rg_name
}

output "vnets" {
  value = {
    for key, vnet in azurerm_virtual_network.vnets : key => {
      id                  = vnet.id
      name                = vnet.name
      resource_group_name = vnet.resource_group_name
    }
  }
}
