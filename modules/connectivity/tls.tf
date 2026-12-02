resource "azurerm_user_assigned_identity" "firewall_tls" {
  name                = module.naming.user_assigned_identity.name
  location            = azurerm_resource_group.connectivity.location
  resource_group_name = azurerm_resource_group.connectivity.name
}

resource "azurerm_key_vault" "firewall_tls" {
  name                       = module.naming.key_vault.name
  location                   = azurerm_resource_group.connectivity.location
  resource_group_name        = azurerm_resource_group.connectivity.name
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  rbac_authorization_enabled = true
  purge_protection_enabled   = false
}

resource "azurerm_role_assignment" "kv_secrets_user_firewall" {
  scope                = azurerm_key_vault.firewall_tls.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.firewall_tls.principal_id
}
