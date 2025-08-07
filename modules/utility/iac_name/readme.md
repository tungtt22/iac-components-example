# iac_name
Generator for names following the DMP naming conventions and using data provided by the [`meta_configuration`](../../meta_configuration/readme.md).

## Example Usage
``` terraform
module "aks_name" {
  source = "./modules/utility/iac_name"
  meta   = module.meta
  name   = "01"
  resource_area = "ks"
  resource_type = "coe"
}
```

## Argument Reference
The following arguments are supported:
* `meta` - (Required) The meta information for setting up the environment.
* `name` - (Required) The name of the resource unique within the product.
* `resource_area` - (Required) The area type of the resource (e.g. data layer - `dl`).
* `resource_type` - (Required) The type of the resource (e.g. relational data base - `rdb`).
----
* `application_name` - (Optional) The full name of the application as used for tags.
* `application` - (Optional) The short version of the application name. (use only internally)
* `business_unit` - (Optional) The BU the application's cost should be attributed to.
* `common_tags` - (Optional) The default set of tags to be added to all resources.
* `cost_center` - (Optional) The cost center ID the incurred cloud costs should be attributed to.
* `cost_type` - (Optional) The type of cost attribution used (`dedicated`/`shared`).
* `environment` - (Optional) The environment name. (use only internally)
* `prefix` - (Optional) The prefix used by every resource name. (use only internally)
* `resource_owner` - (Optional) The official owner of these resources (usually the PM).

## Attribute Reference
The following attributes are exported:
* `common_tags` - The standard set of tags as mandated by DMP.
* `meta` - The meta information for setting up the environment.
* `resource_area` - The area type of the resource (e.g. data layer - `dl`).
* `resource_type` - The type of the resource(e.g. relational data base - `rdb`).
* `value` - The canonical name of the resource according to the naming standards. Some resource types require special naming rules (e.g. storage account). These rules are taken into consideration.

## Link
latest version in [GIT](./modules/utility/iac_name)