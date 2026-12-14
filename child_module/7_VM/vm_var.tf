variable "vm1_child" {
  type = map(object({
    name                = string
  rg_name = string
  location            = string
  size                = string
  admin_username      = string
  nic = string
  caching = string
      storage_account_type = string

    publisher = string
    offer     = string
    sku       = string
    version   = string

  }))
}