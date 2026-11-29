output "log_analytics_workspace_id" {
  value = module.azurerm_log_analytics_workspace.resource_id
}

output "log_analytics_workspace_name" {
  value = module.azurerm_log_analytics_workspace.name
}

output "resource_group_id" {
  value = azurerm_resource_group.secops.id
}

output "resource_group_name" {
  value = azurerm_resource_group.secops.name
}

output "sentinel_onboarding_id" {
  value = azurerm_sentinel_log_analytics_workspace_onboarding.this.id
}

output "subscription_diagnostic_setting_id" {
  value = azurerm_monitor_diagnostic_setting.subscription_activity.id
}
