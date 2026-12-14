resource "azurerm_subnet" "subnet" {
    for_each = var.snet_child
  name                 = each.value.name
  resource_group_name  = each.value.rg_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes

  
}