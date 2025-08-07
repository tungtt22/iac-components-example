output "value" {
  value = var.make_lowercase ? lower(local.value) : local.value
}
