resource "azurerm_network_interface" "nics" {
  for_each = var.nics

  name                = each.value.nic_name
  location            = var.rgs[each.value.rg_key].location
  resource_group_name = var.rgs[each.value.rg_key].rg_name

  ip_configuration {
    name                          = each.value.ip_config_name
    subnet_id                     = var.subnets[each.value.subnet_key].id
    private_ip_address_allocation = each.value.private_ip_address_allocation
    private_ip_address            = each.value.private_ip_address
    public_ip_address_id          = each.value.public_ip_enabled ? azurerm_public_ip.public_ips[each.key].id : null
  }
}

resource "azurerm_public_ip" "public_ips" {
  for_each = {
    for key, nic in var.nics : key => nic if nic.public_ip_enabled
  }

  name                = "${each.value.nic_name}-pip"
  location            = var.rgs[each.value.rg_key].location
  resource_group_name = var.rgs[each.value.rg_key].rg_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_network_interface_security_group_association" "associations" {
  for_each = var.nics

  network_interface_id      = azurerm_network_interface.nics[each.key].id
  network_security_group_id = var.nsgs[each.value.nsg_key].id
}

output "nics" {
  value = {
    for key, nic in azurerm_network_interface.nics : key => {
      id = nic.id
    }
  }
}

output "public_ips" {
  value = {
    for key, public_ip in azurerm_public_ip.public_ips : key => {
      id         = public_ip.id
      ip_address = public_ip.ip_address
    }
  }
}