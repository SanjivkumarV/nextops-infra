resource "azurerm_subnet" "subnets" {
  for_each = var.subnets

  name                 = each.value.subnet_name
  resource_group_name  = var.vnets[each.value.vnet_key].resource_group_name
  virtual_network_name = var.vnets[each.value.vnet_key].name
  address_prefixes     = each.value.address_prefixes
}

output "subnets" {
  value = {
    for key, subnet in azurerm_subnet.subnets : key => {
      id = subnet.id
    }
  }
}
