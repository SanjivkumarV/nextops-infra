variable "subnets" {
  type = map(object({
    subnet_name      = string
    address_prefixes = list(string)
    vnet_key         = string
  }))
}

variable "vnets" {
  type = map(object({
    id                  = string
    name                = string
    resource_group_name = string
  }))
}
