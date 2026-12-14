variable "pip1_child" {
  type = map(object({
    name                = string
  rg_name = string
  location            = string
  allocation_method   = string

  tag = map(string)
  }))
}