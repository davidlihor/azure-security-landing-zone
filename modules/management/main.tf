resource "azurerm_resource_group" "secops" {
  name     = module.naming.resource_group.name
  location = var.location
  tags     = local.common_tags
}
