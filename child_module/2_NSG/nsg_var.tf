variable "nsg1_child" {
  type = map(object({
    nsg_name = string
    location = string
    rg_name = string
    tag = map(string)
    m = map(object({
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