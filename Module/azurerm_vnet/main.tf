resource "azurerm_virtual_network" "next"{
    for_each = var.vnets
    name = each.value.vnetname
    resource_group_name = each.value.resource_group_name
    location = each.value.location
    address_space = each.value.address_space
}