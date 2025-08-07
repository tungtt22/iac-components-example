locals {
  environment      = var.meta == null ? var.environment : var.meta.environment
  env_code         = local.env_map[local.environment]
  environment_name = local.env_map_str[local.environment]
  company          = var.meta == null ? var.company : var.meta.company
  # company_code     = local.company_map[local.company]
  project_code = var.meta == null ? var.project_code : var.meta.project_code
  application  = var.meta == null ? var.application : var.meta.application
  name         = module.replacer.value

  naming_scheme = local.iac_name_templates[local.type_map[var.resource_type].name_scheme]

  iac_name_templates = {
    full                = { template = "{project_code}{company}{env_code}-{name}-{resource_type}", lowercase = false }
    full_lowercase      = { template = "{project_code}{company}{env_code}-{name}-{resource_type}", lowercase = true }
    full_no_application = { template = "{project_code}{company}{env_code}{name}{resource_type}", lowercase = false }
    simple              = { template = "{project_code}{company}{env_code}{name}{resource_type}", lowercase = true }
    name_lower          = { template = "{project_code}{name}", lowercase = true }
    unchanged           = { template = "{name}-{resource_type}", lowercase = false }
    short_name_context  = { template = "{project_code}{company}{env_code}-{name}", lowercase = true }
  }

  common_tags = var.common_tags == null ? {
    Application    = local.application
    Company        = local.company
    CostCenter     = var.meta == null ? var.cost_center : var.meta.cost_center // the cost center is the name used by the costing tool
    Department     = var.meta == null ? var.department : var.meta.department
    Division       = var.meta == null ? var.division : var.meta.division
    Environment    = local.environment_name
    PrimaryOwner   = var.meta == null ? var.primary_owner : var.meta.primary_owner
    SecondaryOwner = var.meta == null ? var.secondary_owner : var.meta.secondary_owner
    UsageScope     = var.meta == null ? var.usage_scope : var.meta.usage_scope
    IntraConnected = var.meta == null ? var.intra_connected : var.meta.intra_connected
    ProjectName    = var.meta == null ? var.project_name : var.meta.project_name
    RID            = var.meta == null ? var.rid : var.meta.rid
  } : var.common_tags

  env_map_str = {
    "dev" : "Development"
    "test" : "Test"
    "stag" : "Staging"
    "prod" : "Production"
    "hub" : "Hub"
    "other" : "Other"
  }

  // maps environment name to number
  env_map = {
    "other" : "0"
    "hub" : "5"
    "dev" : "4"
    "test" : "3"
    "stag" : "2"
    "prod" : "1"
  }

  // maps application types to naming scheme
  type_map = {
    "rdb" : { friendly_name : "Relational DB", name_scheme : "full" }                                // sql db, postgres
    "int" : { friendly_name : "application insights", name_scheme : "full" }                         // application insights
    "adf" : { friendly_name : "data factory (v2)", name_scheme : "full" }                            // data factory 
    "dlsau" : { friendly_name : "storage account (audit)", name_scheme : "simple" }                  // storage account (audit)
    "ehns" : { friendly_name : "event hub namespace", name_scheme : "full" }                         // eventhub namespace
    "kv" : { friendly_name : "key vault", name_scheme : "simple" }                                   // key vault
    "redis" : { friendly_name : "azure cache for redis", name_scheme : "full" }                      // redis
    "sa" : { friendly_name : "storage account", name_scheme : "simple" }                             // storage account 
    "rg" : { friendly_name : "resource group", name_scheme : "full_lowercase" }                      // resource group
    "vn" : { friendly_name : "virtual network", name_scheme : "full_lowercase" }                     // vnet
    "dns" : { friendly_name : "private dns zone", name_scheme : "name_lower" }                       // dns zone
    "dnsl" : { friendly_name : "private dns link", name_scheme : "simple" }                          // dns link
    "vm" : { friendly_name : "virtual machine", name_scheme : "short_name_context" }                 // virtual machine
    "pvt" : { friendly_name : "private endpoint", name_scheme : "full" }                             // private endpoint
    "sgr" : { friendly_name : "signalr", name_scheme : "full" }                                      // Signal/R
    "cdb" : { friendly_name : "azure cosmos db account", name_scheme : "full" }                      // CosmosDB + account
    "mi" : { friendly_name : "managed identity", name_scheme : "full" }                              // managed identity
    "acr" : { friendly_name : "container registry", name_scheme : "simple" }                         // container registry
    "coe" : { friendly_name : "kubernetes cluster", name_scheme : "full_no_application" }            // kubernetes cluster
    "mlws" : { friendly_name : "machine learning workspace", name_scheme : "full" }                  // ml studio workspace
    "mlcc" : { friendly_name : "machine learning compute cluster", name_scheme : "full" }            // ml studio compute cluster
    "ss" : { friendly_name : "search service", name_scheme : "full" }                                // azure search service
    "mon" : { friendly_name : "log analytics workspace", name_scheme : "simple" }                    // azure log analytics workspace
    "ma" : { friendly_name : "maps account", name_scheme : "full" }                                  // azure maps account
    "fun" : { friendly_name : "function app", name_scheme : "full" }                                 // azure function
    "sbns" : { friendly_name : "service bus namespace", name_scheme : "full" }                       // service bus namespace
    "fw" : { friendly_name : "firewall", name_scheme : "full" }                                      // azure firewall
    "rt" : { friendly_name : "route table", name_scheme : "full_lowercase" }                         // azure firewall route table
    "pip" : { friendly_name : "private ip address", name_scheme : "full" }                           // private ip address
    "bas" : { friendly_name : "bastion host", name_scheme : "full" }                                 // bastion host
    "acg" : { friendly_name : "container group", name_scheme : "full" }                              // container group
    "sn" : { friendly_name : "subnet", name_scheme : "full_lowercase" }                              // subnet
    "cmpname" : { friendly_name : "computer name", name_scheme : "unchanged" }                       // computer name
    "lb" : { friendly_name : "Load Balancer", name_scheme : "full" }                                 // Load Balancer
    "nsg" : { friendly_name : "Network Security Group", name_scheme : "full_lowercase" }             // Network Security Group
    "mtl" : { friendly_name : "management lock", name_scheme : "short_name_context" }                // Management Lock
    "vdm" : { friendly_name : "virtual desktop machine", name_scheme : "full" }                      // virtual desktop machine
    "vdp" : { friendly_name : "virtual desktop host pool", name_scheme : "full_lowercase" }          // virtual desktop host pool
    "vdag" : { friendly_name : "virtual desktop application group", name_scheme : "full_lowercase" } // virtual desktop application group
    "vda" : { friendly_name : "virtual desktop application", name_scheme : "full_lowercase" }        // virtual desktop application
    "vdws" : { friendly_name : "virtual desktop workspace", name_scheme : "full_lowercase" }         // virtual desktop application
    "vmext" : { friendly_name : "virtual machine extention", name_scheme : "full_lowercase" }        // virtual machine extention
  }
}
