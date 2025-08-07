output "subnet_id" {
  description = "Contains a list of the the resource id of the subnets"
  value       = azurerm_subnet.subnet.id
}

output "subnet_name" {
  description = "Contains a list of the the name of the subnets"
  value       = azurerm_subnet.subnet.name
}
