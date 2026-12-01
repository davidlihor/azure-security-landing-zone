resource "azurerm_virtual_wan" "this" {
  name                = module.naming.virtual_wan.name
  resource_group_name = azurerm_resource_group.connectivity.name
  location            = azurerm_resource_group.connectivity.location
  type                = "Standard"
}

resource "azurerm_virtual_hub" "this" {
  name                = module.naming.virtual_hub.name
  resource_group_name = azurerm_resource_group.connectivity.name
  location            = azurerm_resource_group.connectivity.location
  virtual_wan_id      = azurerm_virtual_wan.this.id
  address_prefix      = var.hub_address_prefix
  sku                 = "Standard"
}
