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
  resource_type   = "nsg"
}

resource "azurerm_network_security_group" "network_security_group" {
  name                = local.name
  location            = local.location
  resource_group_name = local.resource_group_name

  dynamic "security_rule" {
    for_each = var.security_rules
    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = security_rule.value.direction
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol
      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix
    }
  }

  tags = module.name.common_tags
}
