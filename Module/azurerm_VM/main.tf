resource "azurerm_public_ip" "next" {
for_each = var.VM
name                = "${each.value.name}-pip"
location            = each.value.location
resource_group_name = each.value.resource_group_name
allocation_method   = "Static"

  tags = {
    environment = each.value.env
  }
}
resource "azurerm_network_interface" "next" {
    for_each = var.VM
  name    =               "${each.value.name}-nic"
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.next[each.key].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.next[each.key].id
  }
}
resource "azurerm_network_security_group" "next" {
  for_each = var.VM
  name                = "${each.value.name}-nsg"
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  security_rule {
    name                       = "http"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "ssh"
    priority                   = 103
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = {
    environment = each.value.env
  }
}
resource "azurerm_linux_virtual_machine" "example" {
  for_each =  var.VM
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  size                = "Standard_D2als_v7"
  disable_password_authentication = false
  admin_username      = data.azurerm_key_vault_secret.name[each.key].value
  admin_password = data.azurerm_key_vault_secret.PW[each.key].value
  network_interface_ids = [
    azurerm_network_interface.next[each.key].id,
  ]

    os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}

resource "azurerm_subnet_network_security_group_association" "next" {
  for_each = var.VM
   subnet_id                 = data.azurerm_subnet.next[each.key].id
  network_security_group_id = azurerm_network_security_group.next[each.key].id
}