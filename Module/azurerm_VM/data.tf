data "azurerm_subnet" "next" {
    for_each = var.VM
    name                 = each.value.subnetname
    virtual_network_name = each.value.virtual_network_name
    resource_group_name = each.value.resource_group_name
}


data "azurerm_key_vault" "next" {
  for_each = var.VM
  name                        = each.value.keyvaultname
  resource_group_name         = each.value.resource_group_name
}

data "azurerm_key_vault_secret" "name" {
  for_each = var.VM
  name         = each.value.username
  key_vault_id = data.azurerm_key_vault.next[each.key].id
}

data "azurerm_key_vault_secret" "PW" {
  for_each = var.VM
  name         = each.value.password
  key_vault_id = data.azurerm_key_vault.next[each.key].id
}