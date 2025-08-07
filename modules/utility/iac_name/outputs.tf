output "common_tags" {
  value       = local.common_tags
  description = "The standard set of tags as mandated by DMP."
}

output "meta" {
  value       = var.meta
  description = "The meta information for setting up the environment."
}

output "resource_type" {
  value       = var.resource_type
  description = "The type of the resource(e.g. relational data base - rdb)."
}

output "value" {
  value       = local.name
  description = "The canonical name of the resource according to the naming standards. Some resource types require special naming rules (e.g. storage account). These rules are taken into consideration."
}

output "env_code" {
  value       = local.env_code
  description = "The environment code of the environment"
}
