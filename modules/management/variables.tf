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

variable "retention_days" {
  type = number
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "sentinel_customer_managed_key_enabled" {
  type        = bool
  default     = false
}
