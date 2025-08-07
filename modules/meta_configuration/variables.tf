# COMMON INFOR
variable "application" {
  description = "The name of the application as used for tags."
  type        = string
}

variable "project_code" {
  description = "The code of the application as used for resource naming."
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
  type        = string
}

variable "rg_fix_name" {
  description = "The fixed name of the resource group in which all resources shall be created."
  type        = bool
  default     = false
}


variable "cost_center" {
  description = "The cost center ID the incurred cloud costs should be attributed to."
  type        = string
}

variable "environment" {
  description = "The environment name. (use only internally)"
  default     = "dev"
  type        = string
}

variable "usage_scope" {
  description = "The usage scope for resource internal/customer"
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

variable "cost_type" {
  description = "The type of cost attribution used (dedicated/shared)."
  type        = string
  default     = "dedicated"
}

variable "intra_connected" {
  description = "The resource have connected to internal infrastructure (TRUE/FALSE)."
  type        = string
  default     = "TRUE"
}

variable "rid" {
  description = "Resource ID managed by each company. Enter any value, or NA if not needed."
  type        = string
  default     = "NA"
}

variable "project_name" {
  description = "Project name of this subscription/workload. Enter any value, or NA if not needed."
  type        = string
  default     = "NA"
}

# RESOURCE INFOR
variable "create_keyvault" {
  description = "The condition allow create the key vault used for storing credentials. Default: true"
  type        = bool
  default     = true
}

variable "keyvault_name" {
  description = "the name of keyvault"
  type        = string
  default     = null
}

variable "location" {
  description = "The location/region where all the resources should be deployed. (lower case, without spaces = Functions regions notation)"
  type        = string
  default     = "westeurope"
}

variable "performance_profile" {
  description = "The performance profile to used for opinionated defaults for generated resources (low/medium/high)."
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "The name of the resource group in which all resources shall be created."
  type        = string
  default     = null
}

variable "private_endpoint_name" {
  description = "The subnet wich private endpoint assigned"
  type        = string
  default     = null
}

variable "private_endpoint_subnet_id" {
  description = "The private endpoint for keyvault"
  type        = string
  default     = null
}

variable "kv_public_nw_access" {
  description = "Allow access to keyvault from internet. Defaults to `true`"
  type        = bool
  default     = true
}

variable "vnet" {
  description = "value"
  type = object({
    name          = string
    address_space = list(string)
    subnets       = list(any)
  })
  default = null
}

variable "create_rg" {
  description = "Create resource group or not"
  type        = bool
  default     = true
}
