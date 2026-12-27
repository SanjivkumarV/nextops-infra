variable "vms" {
  type = map(object({
    vm_name        = string
    vm_size        = string
    admin_username = string
    rg_key         = string
    nic_key        = string
  }))
}

variable "admin_ssh_public_key" {
  type = string
}

variable "rgs" {
  type = map(object({
    rg_name  = string
    location = string
  }))
}

variable "nics" {
  type = map(object({
    id = string
  }))
}