module "replacer" {
  source         = "../multi_string_replacer"
  input          = local.naming_scheme.template
  make_lowercase = local.naming_scheme.lowercase
  map = {
    project_code  = local.project_code
    env_code      = local.env_code
    company       = local.company
    resource_type = var.resource_type
    name          = var.name
    application   = local.application
  }
}
