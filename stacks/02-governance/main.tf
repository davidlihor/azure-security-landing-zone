module "governance" {
  source   = "../../modules/governance"
  
  location      = var.location
  region_short  = var.region_short
  environment   = var.environment
  instance      = var.instance
  workload      = var.workload
  org_prefix    = var.org_prefix
  subscriptions = var.subscriptions
  allowed_locations = var.allowed_locations

  tags = {
    managed_by = "terraform"
    stack      = "02-governance"
  }
}
