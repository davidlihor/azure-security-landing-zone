locals {
  common_tags = merge(
    {
      environment = var.environment
      workload    = var.workload
      managed_by  = "terraform"
    },
    var.tags
  )
}

locals {
  subscription_assignments = {
    management   = { sub_id = var.subscriptions.management, mg_id = azurerm_management_group.management.id }
    connectivity = { sub_id = var.subscriptions.connectivity, mg_id = azurerm_management_group.connectivity.id }
    identity     = { sub_id = var.subscriptions.identity, mg_id = azurerm_management_group.identity.id }
    lz_corp      = { sub_id = var.subscriptions.lz_corp, mg_id = azurerm_management_group.corp.id }
    lz_online    = { sub_id = var.subscriptions.lz_online, mg_id = azurerm_management_group.online.id }
    sandbox      = { sub_id = var.subscriptions.sandbox, mg_id = azurerm_management_group.sandbox.id }
  }
}
