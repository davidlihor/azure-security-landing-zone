module "lz-corp" {
  source = "../../modules/workload-lz"

  location                   = var.location
  region_short               = var.region_short
  environment                = var.environment
  instance                   = var.instance
  workload                   = var.workload
  address_space              = var.address_space
  subnets                    = var.subnets
  virtual_hub_id             = data.terraform_remote_state.connectivity.outputs.virtual_hub_id
  private_dns_zone_ids       = data.terraform_remote_state.connectivity.outputs.private_dns_zone_ids
  log_analytics_workspace_id = try(data.terraform_remote_state.management.outputs.log_analytics_workspace_id, null)

  tags = {
    stack = "05-lz-corp"
  }
}
