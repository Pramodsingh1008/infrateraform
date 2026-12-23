resource_groups = {
  core = {
    name       = "hexa-dev-rg"
    location   = "westus"
    Managed_by = "terraform"
    Owner      = "Dev"
  }
}

vnets = {
  primary = {
    vnetname            = "hexa-dev-vnet"
    resource_group_name = "hexa-dev-rg"
    location            = "westus"
    address_space       = ["10.1.0.0/25"]
  }
}

subnet = {
  frontend = {
    subnetname           = "hexa-dev-web-snet"
    virtual_network_name = "hexa-dev-vnet"
    address_prefix       = ["10.1.0.0/28"]
    resource_group_name  = "hexa-dev-rg"
  }
}

keyvault = {
  "kv1" = {
    keyvaultname        = "kv-hexa-dev-001" # Updated for dev & globally unique (3-24 chars)
    location            = "westus"          # Aligned with hexa-dev-rg
    resource_group_name = "hexa-dev-rg"     # Aligned with hexa-dev-rg
    username            = "vm1-admin-user"  # Secret name in Key Vault
    vmusername          = "azureuser"       # Actual VM username
    password            = "vm1-admin-pass"  # Secret name in Key Vault
    vmpassword          = "Password@1234"   # Actual VM password
  }
}

VM = {
  vm1 = {
    name                 = "hexa-dev-web-vm01"
    location             = "westus"
    resource_group_name  = "hexa-dev-rg"
    env                  = "dev"
    subnetname           = "hexa-dev-web-snet"
    virtual_network_name = "hexa-dev-vnet"
    keyvaultname         = "kv-hexa-dev-001" # Matches keyvaultname above
    username             = "vm1-admin-user"  # Matches username secret name above
    password             = "vm1-admin-pass"  # Matches password secret name above
  }
}