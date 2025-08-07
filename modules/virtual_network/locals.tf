locals {
  environment         = var.environment == null ? var.meta.environment : var.environment
  cost_center         = var.cost_center == null ? var.meta.cost_center : var.cost_center
  department          = var.department == null ? var.meta.department : var.department
  primary_owner       = var.primary_owner == null ? var.meta.primary_owner : var.primary_owner
  secondary_owner     = var.secondary_owner == null ? var.meta.secondary_owner : var.secondary_owner
  application         = var.application == null ? var.meta.application : var.application
  project_code        = var.project_code == null ? var.meta.project_code : var.project_code
  location            = var.location == null ? var.meta.location : var.location
  resource_group_name = var.resource_group_name == null ? var.meta.resource_group_name : var.resource_group_name
  company             = var.company == null ? var.meta.company : var.company
  division            = var.division == null ? var.meta.division : var.division
  usage_scope         = var.usage_scope == null ? var.meta.usage_scope : var.usage_scope
  intra_connected     = var.intra_connected == null ? var.meta.intra_connected : var.intra_connected
  name                = module.name.value
}
