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

variable "location" {
  description = "Azure location."
  type        = string
  default     = null
}

variable "name" {
  description = "The name of security group"
  type        = string
}

variable "security_rules" {
  description = "Network security rules"
  type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
}

variable "resource_group_name" {
  description = "The name of Resource group"
  type        = string
  default     = null
}
