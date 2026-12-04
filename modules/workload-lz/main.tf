resource "azurerm_resource_group" "network" {
  name     = module.naming.resource_group.name
  location = var.location
  tags     = local.common_tags
}
