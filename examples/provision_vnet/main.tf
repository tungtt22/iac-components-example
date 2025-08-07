module "meta" {
  source              = "git::https://github.com/_git/infra-components-example//modules/meta_configuration?ref=v1.0.0"
  environment         = var.environment
  application         = var.application
  cost_center         = var.cost_center
  resource_group_name = var.resource_group_name
  company             = var.company
  department          = var.department
  division            = var.division
  primary_owner       = var.primary_owner
  secondary_owner     = var.secondary_owner
  usage_scope         = var.usage_scope
  project_code        = var.project_code
  location            = var.location
  intra_connected     = var.intra_connected
  create_keyvault     = false
  keyvault_name       = var.keyvault_name
}

module "route_table" {
  source = "git::https://github.com/_git/infra-components-example//modules/virtual_network/route_table?ref=v1.0.1"
  meta   = module.meta
  name   = "example"
  routes = [{
    name           = "VPN"
    address_prefix = "10.1.0.0/16"
    next_hop_type  = "VnetLocal"
  }]
}

module "security_group" {
  source = "git::https://github.com/_git/infra-components-example//modules/virtual_network/security_group?ref=v1.2.0"
  meta   = module.meta
  name   = "example"
  security_rules = [{
    name                       = "open-ssh"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }]
}

module "vnet" {
  depends_on    = [module.route_table, module.security_group]
  source        = "../../modules/virtual_network"
  meta          = module.meta
  name          = "example"
  location      = var.location
  address_space = ["10.10.0.0/16"]
  subnets = [
    {
      name              = "platform"
      address_prefixes  = ["10.10.1.0/24"]
      service_endpoints = ["Microsoft.Storage"]
      delegations       = []
      route_table_id    = module.route_table.id
      security_group_id = module.security_group.id
    },
    {
      name                                      = "database"
      address_prefixes                          = ["10.10.2.0/24"]
      service_endpoints                         = ["Microsoft.Storage"]
      private_endpoint_network_policies_enabled = true
      delegations = [{
        name = "Microsoft.DBforPostgreSQL.flexibleServers"
        service_delegation = {
          name    = "Microsoft.DBforPostgreSQL/flexibleServers"
          actions = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
        }
      }]
    },
    {
      name              = "gateway"
      address_prefixes  = ["10.10.3.0/24"]
      service_endpoints = ["Microsoft.Storage"]
      delegations       = []
    },
    {
      name              = "general"
      address_prefixes  = ["10.10.4.0/24"]
      service_endpoints = ["Microsoft.Storage"]
      delegations       = []
    }
  ]
}
