data "azurerm_client_config" "current" {}


resource "azurerm_key_vault" "next" {
  for_each = var.keyvault
  name                        = each.value.keyvaultname
  location                    = each.value.location
  resource_group_name         = each.value.resource_group_name
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  sku_name                    = "standard"
  rbac_authorization_enabled  = false
  enabled_for_disk_encryption = false
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    secret_permissions = [
      "Get",
      "List",
      "Set",
      "Delete",
      "Purge"
    ]
  }
}

resource "azurerm_key_vault_secret" "vm_username" {
  for_each = var.keyvault
  name         = each.value.username
  value        = each.value.vmusername
  key_vault_id = azurerm_key_vault.next[each.key].id
}

resource "azurerm_key_vault_secret" "vm_password" {
    for_each = var.keyvault
  name         = each.value.password
  value        = each.value.vmpassword
  key_vault_id = azurerm_key_vault.next[each.key].id
}
