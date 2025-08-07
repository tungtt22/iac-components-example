module "name" {
  source          = "../../utility/iac_name"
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
  resource_type   = "rt"
}

resource "azurerm_route_table" "route_table" {
  name                          = local.name
  location                      = local.location
  resource_group_name           = local.resource_group_name
  disable_bgp_route_propagation = var.disable_bgp_route_propagation

  dynamic "route" {
    for_each = var.routes
    content {
      name                   = route.value.name
      address_prefix         = route.value.address_prefix
      next_hop_type          = route.value.next_hop_type
      next_hop_in_ip_address = route.value.next_hop_in_ip_address
    }
  }
  tags = module.name.common_tags
}
