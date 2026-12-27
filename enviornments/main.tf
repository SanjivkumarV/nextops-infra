terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

module "rgs" {
  source = "../Child/azurerm_resource_group"

  rgs = {
    main = {
      rg_name  = "rg-nextops-${var.environment}"
      location = var.location
    }
  }
}

module "vnets" {
  source = "../Child/azurerm_virtual_network"

  rgs = module.rgs.rgs
  vnets = {
    main = {
      vnet_name     = "vnet-nextops-${var.environment}"
      address_space = [var.vnet_address_space]
      rg_key        = "main"
    }
  }
}

module "subnets" {
  source = "../Child/azurerm_subnet"

  vnets = module.vnets.vnets
  subnets = {
    main = {
      subnet_name      = "snet-nextops-${var.environment}"
      address_prefixes = [var.subnet_address_prefix]
      vnet_key         = "main"
    }
  }
}

module "nsgs" {
  source = "../Child/azurerm_nsg"

  rgs = module.rgs.rgs
  nsgs = {
    main = {
      nsg_name = "nsg-nextops-${var.environment}"
      rg_key   = "main"
      security_rules = var.public_web_access ? {
        http = {
          name                       = "allow-http"
          priority                   = 100
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "80"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
        https = {
          name                       = "allow-https"
          priority                   = 110
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "443"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
      } : {}
    }
  }
}

module "nics" {
  source = "../Child/azurerm_network_interface"

  rgs     = module.rgs.rgs
  subnets = module.subnets.subnets
  nsgs    = module.nsgs.nsgs
  nics = {
    main = {
      nic_name                      = "nic-nextops-${var.environment}"
      rg_key                        = "main"
      subnet_key                    = "main"
      nsg_key                       = "main"
      ip_config_name                = "internal"
      private_ip_address_allocation = "Dynamic"
      public_ip_enabled             = var.public_web_access
    }
  }
}

module "vms" {
  source = "../Child/azurerm_Linux_virtual_machine"

  rgs                  = module.rgs.rgs
  nics                 = module.nics.nics
  admin_ssh_public_key = var.admin_ssh_public_key
  vms = {
    main = {
      vm_name        = "vm-nextops-${var.environment}"
      vm_size        = var.vm_size
      admin_username = var.admin_username
      rg_key         = "main"
      nic_key        = "main"
    }
  }
}
