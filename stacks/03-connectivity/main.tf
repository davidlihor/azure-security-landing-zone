module "connectivity" {
  source = "../../modules/connectivity"

  location                   = var.location
  region_short               = var.region_short
  environment                = var.environment
  instance                   = var.instance
  workload                   = var.workload
  firewall_sku_tier          = var.firewall_sku_tier
  log_analytics_workspace_id = var.log_analytics_workspace_id
  hub_address_prefix         = var.hub_address_prefix

  tags = {
    managed_by = "terraform"
    stack      = "03-connectivity"
  }
}
