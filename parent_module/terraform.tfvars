parent_rg = {
  rg1 = {
    name     = "odisha"
    location = "Central India"
} }
parent_nsg = {
  nsg1 = {
    nsg_name = "odisha_nsg"
    location = "Central India"
    rg_name  = "odisha"

    tag = {
      name = "annu"
      date = "01.12.2026"
    }

    m = {
      set_rules1 = {
        name                       = "test123"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
}
parent_vnet = {
  vnet1 = {
    name          = "odisha_vnet"
    location      = "Central India"
    rg_name       = "odisha"
    address_space = ["10.0.0.0/16"]
  }
}

parent_subnet = {
  subnet1 = {
    name                 = "odisha_subnet"
    rg_name              = "odisha"
    virtual_network_name = "odisha_vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

parent_pip = {
  pip1 = {
    name                    = "odisha_pip"
    rg_name                 = "odisha"
    location                = "Central India"
    allocation_method       = "Static"
    idle_timeout_in_minutes = 10

    tag = {
      name = "annu"
      date = "01.12.2026"
    }
  }
}

parent_nic = {
  nic1 = {
    nic_name    = "odisha_nic"
    location    = "Central India"
    rg_name     = "odisha"
    subnet_name = "odisha_subnet"
    vnet_name   = "odisha_vnet"
    pip_name    = "odisha_pip"

    k = {
      k1 = {
        name                          = "ip1"
        private_ip_address_allocation = "Dynamic"
      }
    }
  }
}

parent_vm = {
  vm1 = {
    name           = "odisha_vm"
    rg_name        = "odisha"
    location       = "Central India"
    size           = "Standard_D2s_v5"
    admin_username = "odisha_vm"
    admin_password = "My-password15"

    nic = "odisha_nic"

    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"

    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
