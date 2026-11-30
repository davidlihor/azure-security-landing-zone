resource "azurerm_management_group" "root" {
  name                       = local.management_group_names.root.name
  display_name               = local.management_group_names.root.display_name
  parent_management_group_id = data.azurerm_management_group.root.id
}

resource "azurerm_management_group" "platform" {
  name                       = local.management_group_names.platform.name
  display_name               = local.management_group_names.platform.display_name
  parent_management_group_id = azurerm_management_group.root.id
}

resource "azurerm_management_group" "landing_zones" {
  name                       = local.management_group_names.landing_zones.name
  display_name               = local.management_group_names.landing_zones.display_name
  parent_management_group_id = azurerm_management_group.root.id
}

resource "azurerm_management_group" "sandbox" {
  name                       = local.management_group_names.sandbox.name
  display_name               = local.management_group_names.sandbox.display_name
  parent_management_group_id = azurerm_management_group.root.id
}

resource "azurerm_management_group" "decommissioned" {
  name                       = local.management_group_names.decommissioned.name
  display_name               = local.management_group_names.decommissioned.display_name
  parent_management_group_id = azurerm_management_group.root.id
}

resource "azurerm_management_group" "management" {
  name                       = local.management_group_names.management.name
  display_name               = local.management_group_names.management.display_name
  parent_management_group_id = azurerm_management_group.platform.id
}

resource "azurerm_management_group" "connectivity" {
  name                       = local.management_group_names.connectivity.name
  display_name               = local.management_group_names.connectivity.display_name
  parent_management_group_id = azurerm_management_group.platform.id
}

resource "azurerm_management_group" "identity" {
  name                       = local.management_group_names.identity.name
  display_name               = local.management_group_names.identity.display_name
  parent_management_group_id = azurerm_management_group.platform.id
}

resource "azurerm_management_group" "corp" {
  name                       = local.management_group_names.corp.name
  display_name               = local.management_group_names.corp.display_name
  parent_management_group_id = azurerm_management_group.landing_zones.id
}

resource "azurerm_management_group" "online" {
  name                       = local.management_group_names.online.name
  display_name               = local.management_group_names.online.display_name
  parent_management_group_id = azurerm_management_group.landing_zones.id
}

resource "azurerm_management_group_subscription_association" "this" {
  for_each = { for k, v in local.subscription_assignments : k => v if v.sub_id != null }

  management_group_id = each.value.mg_id
  subscription_id     = "/subscriptions/${each.value.sub_id}"
}
