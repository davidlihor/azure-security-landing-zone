data "azurerm_client_config" "current" {}

data "azurerm_management_group" "root" {
  name = data.azurerm_client_config.current.tenant_id
}

data "azurerm_policy_definition" "allowed_locations" {
  name = "e56962a6-4747-49cd-b67b-bf8b01975c4c"
}

data "azurerm_policy_definition" "allowed_locations_rg" {
  name = "e765b5de-1225-4ba3-bd56-1ac6695af988"
}

data "azurerm_policy_definition" "require_tag_rg" {
  name = "96670d01-0a4d-4649-9c89-2d3abc0a5025"
}

data "azurerm_policy_definition" "require_https_storage" {
  name = "404c3081-a854-4457-ae30-26a93ef643f9"
}

data "azurerm_policy_definition" "deny_public_ip" {
  name = "83a86a26-fd1f-447c-b59d-e51f44264114"
}

data "azurerm_policy_definition" "not_allowed_resource_types" {
  name = "6c112d4e-5bc7-47ae-a041-ea2d9dccd749"
}
