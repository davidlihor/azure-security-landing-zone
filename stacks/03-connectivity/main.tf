module "connectivity" {
  source = "../../modules/connectivity"

  location                   = var.location
  region_short               = var.region_short
  environment                = var.environment
  instance                   = var.instance
  workload                   = var.workload
  firewall_sku_tier          = var.firewall_sku_tier
  log_analytics_workspace_id = try(data.terraform_remote_state.management.outputs.log_analytics_workspace_id, null)
  hub_address_prefix         = var.hub_address_prefix
  tls_certificate_secret_id  = var.tls_certificate_secret_id
  private_dns_zones          = var.private_dns_zones

  tags = {
    managed_by = "terraform"
    stack      = "03-connectivity"
  }
}
