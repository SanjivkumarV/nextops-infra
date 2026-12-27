variable "nsgs" {
  type = map(object({
    nsg_name = string
    rg_key   = string
    security_rules = map(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  }))
}

variable "rgs" {
  type = map(object({
    rg_name  = string
    location = string
  }))
}
