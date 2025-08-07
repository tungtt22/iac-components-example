locals {
  environment         = lower(var.environment)
  application         = var.application
  project_code        = var.project_code
  resource_group_name = var.resource_group_name == null ? lower(local.project_code) : var.resource_group_name
  performance_profile = var.performance_profile == null ? (local.environment == "dev" ? "low" : (local.environment == "prod" ? "high" : "medium")) : var.performance_profile
  performance_map     = module.opinionated_defaults.values
}

module "opinionated_defaults" {
  source      = "../opinionated_defaults"
  environment = local.performance_profile
}
