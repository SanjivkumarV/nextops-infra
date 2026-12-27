resource "azurerm_resource_group" "rgs" {
  for_each = var.rgs

  name     = each.value.rg_name
  location = each.value.location
}

output "rgs" {
  value = {
    for key, rg in azurerm_resource_group.rgs : key => {
      id       = rg.id
      rg_name  = rg.name
      location = rg.location
    }
  }
}