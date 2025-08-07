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
  type        = string
}

variable "department" {
  description = "The department the application's cost should be attributed to."
  type        = string
}

variable "division" {
  description = "The division the application's cost should be attributed to."
  default     = null
  type        = string
}

variable "cost_center" {
  description = "The cost center ID the incurred cloud costs should be attributed to."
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
  type        = string
}

variable "secondary_owner" {
  description = "The secondary owner of these resources."
  type        = string
}

variable "location" {
  description = "The location/region where all the resources should be deployed. (lower case, without spaces = Functions regions notation)"
  type        = string
}

variable "resource_group_name" {
  description = "The name of resource group will createds"
  type        = string
}

variable "keyvault_name" {
  description = "The name will be using for create keyvault"
  type        = string
  default     = "general"
}

# variable "subnets" {
#   description = "Subnets configuration"
#   type = list(object({
#     name                                      = string
#     address_prefixes                          = list(string)
#     private_endpoint_network_policies_enabled = optional(bool, false)
#     service_endpoints                         = optional(set(string))
#     route_table_id                            = optional(string)
#     security_group_id                         = optional(string)
#     delegations = optional(list(object({
#       name = string
#       service_delegation = object({
#         name    = string
#         actions = optional(list(string))
#       })
#     })))
#   }))
#   default = []
# }
