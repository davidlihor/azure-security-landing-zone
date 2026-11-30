module "naming" {
  source  = "Azure/naming/azurerm"
  version = "~> 0.4"

  suffix = [var.workload, var.environment, var.region_short, var.instance]
}

locals {
  management_group_names = {
    root = {
      name         = "mg-${var.org_prefix}-root"
      display_name = upper(var.org_prefix)
    }
    platform = {
      name         = "mg-${var.org_prefix}-platform"
      display_name = "Platform"
    }
    management = {
      name         = "mg-${var.org_prefix}-platform-management"
      display_name = "Management"
    }
    connectivity = {
      name         = "mg-${var.org_prefix}-platform-connectivity"
      display_name = "Connectivity"
    }
    identity = {
      name         = "mg-${var.org_prefix}-platform-identity"
      display_name = "Identity"
    }
    landing_zones = {
      name         = "mg-${var.org_prefix}-landing-zones"
      display_name = "Landing Zones"
    }
    corp = {
      name         = "mg-${var.org_prefix}-lz-corp"
      display_name = "Corp"
    }
    online = {
      name         = "mg-${var.org_prefix}-lz-online"
      display_name = "Online"
    }
    sandbox = {
      name         = "mg-${var.org_prefix}-sandbox"
      display_name = "Sandbox"
    }
    decommissioned = {
      name         = "mg-${var.org_prefix}-decommissioned"
      display_name = "Decommissioned"
    }
  }
}
