module  "hexa-rg" {
    source = "../../Module/azurerm_rg"
    resource_groups = var.resource_groups
}

module  "hexa-vnet" {
source =   "../../Module/azurerm_vnet"
vnets = var.vnets
depends_on = [ module.hexa-rg ]
}


module "hexa-subnet" {
  source = "../../Module/azurerm_Subnet"
  subnet = var.subnet
  depends_on = [ module.hexa-vnet ]
}

module "keyvault"{
    source = "../../Module/azurerm_keyvault"
    keyvault = var.keyvault
    depends_on = [ module.hexa-rg,module.hexa-subnet ]
}
module "vm" {
  source = "../../Module/azurerm_VM"
  VM = var.VM
  depends_on = [ module.hexa-subnet, module.keyvault,module.hexa-vnet ]
}