resource "azurerm_resource_group" "connectivity" {
  name     = module.naming.resource_group.name
  location = var.location
  tags     = local.common_tags
}