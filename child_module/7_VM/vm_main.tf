resource "azurerm_linux_virtual_machine" "linux" {
    for_each = var.vm1_child
  name                = each.value.name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  network_interface_ids = [
  data.azurerm_network_interface.nic_data[each.key].id
]
  

  os_disk {
    caching              = each.value.caching
    storage_account_type = each.value.storage_account_type
  }

  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
}

data "azurerm_network_interface" "nic_data" {
  for_each = var.vm1_child

  name                = each.value.nic
  resource_group_name = each.value.rg_name
}
