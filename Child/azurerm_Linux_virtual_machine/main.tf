resource "azurerm_linux_virtual_machine" "vms" {

  for_each = var.vms

  name                = each.value.vm_name
  resource_group_name = var.rgs[each.value.rg_key].rg_name
  location            = var.rgs[each.value.rg_key].location
  size                = each.value.vm_size
  admin_username      = each.value.admin_username
  network_interface_ids = [
    var.nics[each.value.nic_key].id
  ]

  disable_password_authentication = true

  admin_ssh_key {
    username   = each.value.admin_username
    public_key = var.admin_ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
}

output "vms" {
  value = {
    for key, vm in azurerm_linux_virtual_machine.vms : key => {
      id         = vm.id
      private_ip = vm.private_ip_address
    }
  }
}

