variable "nics" {
  type = map(object({
    nic_name                      = string
    rg_key                        = string
    subnet_key                    = string
    nsg_key                       = string
    ip_config_name                = string
    private_ip_address_allocation = string
    private_ip_address            = optional(string)
    public_ip_enabled             = optional(bool, false)
  }))
}

variable "rgs" {
  type = map(object({
    rg_name  = string
    location = string
  }))
}

variable "subnets" {
  type = map(object({
    id = string
  }))
}

variable "nsgs" {
  type = map(object({
    id = string
  }))
}
