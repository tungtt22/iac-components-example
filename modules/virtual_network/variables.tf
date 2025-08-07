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

# RESOURCE SPECIFIC INFOR
variable "name" {
  description = "The name of the vnet within the project."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
  default     = null
}

variable "location" {
  description = "Azure location."
  type        = string
  default     = null
}

variable "address_space" {
  description = "VNET address space"
  type        = list(string)
}

variable "subnets" {
  description = "Subnets configuration"
  type = list(object({
    name                                      = string
    address_prefixes                          = list(string)
    private_endpoint_network_policies_enabled = optional(bool, false)
    service_endpoints                         = optional(set(string))
    route_table_id                            = optional(string)
    security_group_id                         = optional(string)
    delegations = optional(list(object({
      name = string
      service_delegation = object({
        name    = string
        actions = optional(list(string))
      })
    })))
  }))
  default = []
}
