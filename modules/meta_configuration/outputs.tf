output "application" {
  value = local.application
}

output "company" {
  value = var.company
}

output "department" {
  value = var.department
}

output "division" {
  value = var.division
}

output "intra_connected" {
  value = var.intra_connected
}

output "cost_center" {
  value = var.cost_center
}

output "cost_type" {
  value = var.cost_type
}

output "environment" {
  value = local.environment
}

output "keyvault" {
  value = var.create_keyvault ? module.kv[0].id : (var.keyvault_name == "__None__" ? null : var.keyvault_name)
}

output "location" {
  value = var.location
}

output "performance_map" {
  value = local.performance_map
}

output "project_code" {
  description = "The project_code used by every resource name."
  value       = var.project_code
}

output "resource_group_name" {
  value = var.create_rg ? module.rg[0].resource_group_name : (var.resource_group_name == "__None__" ? null : var.resource_group_name)
}

output "resource_group_id" {
  value = var.create_rg ? module.rg[0].resource_group_id : null
}

output "primary_owner" {
  value = var.primary_owner
}

output "secondary_owner" {
  value = var.secondary_owner
}

output "usage_scope" {
  value = var.usage_scope
}

output "rid" {
  value = var.rid
}

output "project_name" {
  value = var.project_name
}
