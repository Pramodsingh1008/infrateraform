resource "azurerm_subnet" "next"{
    for_each = var.subnet
    name = each.value.subnetname
    virtual_network_name = each.value.virtual_network_name
    address_prefixes = each.value.address_prefix
    resource_group_name = each.value.resource_group_name
}