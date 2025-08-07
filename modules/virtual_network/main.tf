module "name" {
  source          = "../utility/iac_name"
  meta            = var.meta
  name            = var.name
  application     = local.application
  environment     = local.environment
  project_code    = local.project_code
  company         = local.company
  division        = local.division
  usage_scope     = local.usage_scope
  intra_connected = local.intra_connected
  department      = local.department
  cost_center     = local.cost_center
  primary_owner   = local.primary_owner
  secondary_owner = local.secondary_owner
  resource_type   = "vn"
}

resource "azurerm_virtual_network" "vnet" {
  name                = local.name
  address_space       = var.address_space
  location            = local.location
  resource_group_name = local.resource_group_name
  tags                = module.name.common_tags

  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}

module "subnets" {
  source              = "./subnet"
  for_each            = { for index, subnet in var.subnets : subnet.name => subnet }
  resource_group_name = local.resource_group_name
  meta                = var.meta
  application         = local.application
  environment         = local.environment
  project_code        = local.project_code
  company             = local.company
  division            = local.division
  usage_scope         = local.usage_scope
  intra_connected     = local.intra_connected
  department          = local.department
  cost_center         = local.cost_center
  primary_owner       = local.primary_owner
  secondary_owner     = local.secondary_owner
  subnet              = each.value
  vnet_name           = azurerm_virtual_network.vnet.name
  route_table_id      = can(each.value.route_table_id) ? each.value.route_table_id : null
  security_group_id   = can(each.value.security_group_id) ? each.value.security_group_id : null
}
