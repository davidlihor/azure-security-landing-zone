module "management" {
  source   = "../../modules/management"
  location = "germanywestcentral"

  workload       = "mgmt"
  environment    = "prod"
  region_short   = "gwc"
  instance       = "001"
  retention_days = 30

  tags = {
    managed_by = "terraform"
    stack      = "01-management"
  }
}
