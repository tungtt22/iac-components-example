# COMMON INFOR
variable "meta" {
  type        = any
  description = "The meta information for setting up the environment."
}

variable "application" {
  description = "The name of the application as used for tags."
  default     = null
  type        = string
}

variable "project_code" {
  description = "The code of the application as used for resource naming."
  default     = null
  type        = string
}

variable "company" {
  description = "The short name of the company."
  default     = null
  type        = string
}

variable "department" {
  description = "The department the application's cost should be attributed to."
  default     = null
  type        = string
}

variable "division" {
  description = "The division the application's cost should be attributed to."
  default     = null
  type        = string
}

variable "cost_center" {
  description = "The cost center ID the incurred cloud costs should be attributed to."
  default     = null
  type        = string
}

variable "intra_connected" {
  description = "Is resource need connect to company infra"
  default     = null
  type        = string
}

variable "environment" {
  description = "The environment name. (use only internally)"
  default     = "dev"
  type        = string
}

variable "usage_scope" {
  description = "The usage scope for resource internal/customer"
  default     = null
  type        = string
}

variable "primary_owner" {
  description = "The primary owner of these resources who will manage/use resouces."
  default     = null
  type        = string
}

variable "secondary_owner" {
  description = "The secondary owner of these resources."
  default     = null
  type        = string
}

variable "disable_bgp_route_propagation" {
  description = "Boolean flag which controls propagation of routes learned by BGP on that route table. True means disable."
  type        = bool
  default     = false
}

variable "location" {
  description = "Azure location."
  type        = string
  default     = null
}

variable "name" {
  description = "Route name"
  type        = string
}

variable "routes" {
  description = "Route table configuration"
  type = list(object({
    name                                      = string
    address_prefix                            = string
    next_hop_type                             = string
    next_hop_in_ip_address                    = optional(string, null)
    private_endpoint_network_policies_enabled = optional(bool, false)
  }))
}

variable "resource_group_name" {
  description = "The name of Resource group"
  type        = string
  default     = null
}
