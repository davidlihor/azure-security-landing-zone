variable "subscription_id" {
  type        = string
  description = "The Azure subscription ID used to deploy the management stack resources."
}

variable "location" {
  type = string
}

variable "workload" {
  type = string
}

variable "environment" {
  type = string
}

variable "region_short" {
  type = string
}

variable "instance" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "firewall_sku_tier" {
  type = string
}

variable "log_analytics_workspace_id" {
  type = string
}

variable "hub_address_prefix" {
  type = string
}
