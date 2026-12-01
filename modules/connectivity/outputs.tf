output "resource_group_name" {
  value = azurerm_resource_group.connectivity.name
}

output "virtual_wan_id" {
  value = azurerm_virtual_wan.this.id
}

output "virtual_hub_id" {
  value = azurerm_virtual_hub.this.id
}

output "firewall_private_ip" {
  value = azurerm_firewall.this.virtual_hub[0].private_ip_address
}
