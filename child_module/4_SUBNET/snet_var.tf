variable "snet_child" {
  type = map(object({
     name                 = string
  rg_name  = string
  virtual_network_name = string
  address_prefixes     = list(string)
  }))
}