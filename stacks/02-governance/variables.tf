variable "subscription_id" {
  type        = string
  description = "The Azure subscription ID used to deploy the management stack resources."
}

variable "location" {
  type = string
}

variable "region_short" {
  type = string
}

variable "environment" {
  type = string
}

variable "instance" {
  type = string
}

variable "workload" {
  type    = string
  default = "gov"
}

variable "org_prefix" {
  type = string
}

variable "subscriptions" {
  type = object({
    management   = optional(string)
    connectivity = optional(string)
    identity     = optional(string)
    lz_corp      = optional(string)
    lz_online    = optional(string)
    sandbox      = optional(string)
  })
  default = {}
}

variable "allowed_locations" {
  description = "Lista regiunilor Azure permise in organizatie"
  type        = list(string)
  default     = ["germanywestcentral", "westeurope"]
}
