module "sn_name" {
  source          = "../../utility/iac_name"
  meta            = var.meta
  name            = var.subnet.name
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
  resource_type   = "sn"
}

resource "azurerm_subnet" "subnet" {
  name                                          = module.sn_name.value
  virtual_network_name                          = var.vnet_name
  address_prefixes                              = var.subnet.address_prefixes
  resource_group_name                           = local.resource_group_name
  private_link_service_network_policies_enabled = can(var.subnet.private_link_service_network_policies_enabled) ? var.subnet.private_link_service_network_policies_enabled : false
  service_endpoints                             = var.subnet.service_endpoints

  dynamic "delegation" {
    for_each = var.subnet.delegations == null ? [] : var.subnet.delegations
    content {
      name = delegation.value.name
      service_delegation {
        name    = delegation.value.service_delegation.name
        actions = delegation.value.service_delegation.actions
      }
    }
  }
}

resource "azurerm_subnet_route_table_association" "route_table_association" {
  depends_on     = [azurerm_subnet.subnet]
  count          = var.route_table_id == null ? 0 : 1
  subnet_id      = azurerm_subnet.subnet.id
  route_table_id = var.route_table_id
}

resource "azurerm_subnet_network_security_group_association" "security_group_association" {
  depends_on                = [azurerm_subnet.subnet]
  count                     = var.security_group_id == null ? 0 : 1
  subnet_id                 = azurerm_subnet.subnet.id
  network_security_group_id = var.security_group_id
}
