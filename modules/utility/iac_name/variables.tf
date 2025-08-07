variable "meta" {
  description = "The meta information for setting up the environment."
  type        = any
}

variable "name" {
  description = "The name of the resource unique within the product."
  type        = string
}

variable "resource_type" {
  description = "The type of the resource(e.g. relational data base - rdb)."
  type        = string
}

variable "application" {
  description = "The name of the application as used for tags."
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

variable "division" {
  description = "The division the application's cost should be attributed to."
  default     = null
  type        = string
}

variable "common_tags" {
  description = "The default set of tags to be added to all resources."
  default     = null
  type        = any
}

variable "cost_center" {
  description = "The cost center ID the incurred cloud costs should be attributed to."
  type        = string
}

variable "intra_connected" {
  description = "Is resource need connect to company infra (TRUE/FALSE)"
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

variable "department" {
  description = "Subdividing the Division. Enter any value, or NA if not needed"
  type        = string
  default     = "NA"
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
