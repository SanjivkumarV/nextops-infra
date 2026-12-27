variable "rgs" {
  type = map(object({
    rg_name  = string
    location = string
  }))
}

variable "vnets" {
  type = map(object({
    vnet_name     = string
    address_space = list(string)
    rg_key        = string
  }))
}
