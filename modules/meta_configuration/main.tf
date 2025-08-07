module "rg" {
  source          = "../resource_group"
  count           = var.create_rg ? 1 : 0
  name            = local.resource_group_name
  application     = local.application
  location        = var.location
  department      = var.department
  cost_center     = var.cost_center
  environment     = local.environment
  company         = var.company
  division        = var.division
  usage_scope     = var.usage_scope
  intra_connected = var.intra_connected
  project_code    = var.project_code
  primary_owner   = var.primary_owner
  secondary_owner = var.secondary_owner
  fix_name        = var.rg_fix_name
}

module "kv" {
  source = "../key_vault"

  count               = var.create_keyvault ? 1 : 0
  meta                = null
  name                = var.keyvault_name == null ? "secret" : var.keyvault_name
  resource_group_name = var.create_rg ? module.rg.resource_group_name : var.resource_group_name
  application         = local.application
  department          = var.department
  cost_center         = var.cost_center
  environment         = local.environment
  location            = var.location
  company             = var.company
  division            = var.division
  usage_scope         = var.usage_scope
  intra_connected     = var.intra_connected
  project_code        = var.project_code
  primary_owner       = var.primary_owner
  secondary_owner     = var.secondary_owner

  public_network_access_enabled = var.kv_public_nw_access
  performance_map               = local.performance_map
  private_endpoint_name         = var.private_endpoint_name
  private_endpoint_subnet_id    = var.private_endpoint_subnet_id
}

module "vnet" {
  source = "../virtual_network"

  count         = var.vnet == null ? 0 : 1
  name          = var.vnet.name
  address_space = can(var.vnet.address_space) ? var.vnet.address_space : []
  subnets       = can(var.vnet.subnets) ? var.vnet.subnets : []

  meta                = null
  resource_group_name = var.create_rg ? module.rg.resource_group_name : var.resource_group_name
  application         = local.application
  department          = var.department
  cost_center         = var.cost_center
  environment         = local.environment
  location            = var.location
  company             = var.company
  division            = var.division
  usage_scope         = var.usage_scope
  intra_connected     = var.intra_connected
  project_code        = var.project_code
  primary_owner       = var.primary_owner
  secondary_owner     = var.secondary_owner
}
