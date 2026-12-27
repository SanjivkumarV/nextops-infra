output "resource_group_name" {
  value = module.rgs.rgs["main"].rg_name
}

output "virtual_network_id" {
  value = module.vnets.vnets["main"].id
}

output "vm_private_ip" {
  value = module.vms.vms["main"].private_ip
}

output "vm_public_ip" {
  value = var.public_web_access ? module.nics.public_ips["main"].ip_address : null
}
