module "rg" {
  source   = "../child_module/1_RG"
  rg_child = var.parent_rg
}

module "NSG" {
  depends_on = [module.rg]
  source     = "../child_module/2_NSG"
  nsg1_child = var.parent_nsg
}

module "VNET" {
  depends_on  = [module.NSG]
  source      = "../child_module/3_VNET"
  vnet1_child = var.parent_vnet
}

module "SUBNET" {
  depends_on = [module.VNET]
  source     = "../child_module/4_SUBNET"
  snet_child = var.parent_subnet
}

module "PIP" {
  depends_on = [module.rg]
  source     = "../child_module/5_PIP"
  pip1_child = var.parent_pip
}

module "NIC" {
  depends_on = [module.PIP, module.SUBNET]
  source     = "../child_module/6_NIC"
  nic1_child = var.parent_nic
}

module "VM" {
  depends_on = [module.NIC]
  source     = "../child_module/7_VM"
  vm1_child  = var.parent_vm
}







