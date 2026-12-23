resource "azurerm_resource_group" "next"{
    for_each = var.resource_groups
    name = each.value.name
    location = each.value.location
    tags = {
      Managed_by = each.value.Managed_by
      Owner = each.value.Owner
    }
    }
