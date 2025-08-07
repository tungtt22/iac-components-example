# meta_configuration
The meta configuration instance defines global meta information used for this project.

## Example Usage
``` terraform
module "meta" {
  source = "./modules/meta_configuration"
  application_name = "Project Config"
  cost_center = "12345"
}
```

## Argument Reference
The following arguments are supported:

* `application_name` - (Requried) The full name of the application as used for tags. 
* `cost_center` - (Required) The cost center ID the incurred cloud costs should be attributed to.
* `business_unit` - (Optional) The BU the application's cost should be attributed to. Faults to `dmp`
* `common_tags` - (Optional) The default set of tags to be added to all resources. Defaults to the following tags:
``` terraform
{
    Environment        = local.environment
    application        = local.application
    CostCenter         = "common"
    "Application Name" = "Digital Manufacturing Platform"
    BU                 = "dmp"
    costtype           = "shared"
}
```
* `cost_type` - (Optional) The type of cost attribution used (dedicated/shared). Defaults to `dedicated`
* `keyvault` - (Optional) The id of the key vault used for storing credentials.
* `location` - (Optional) The location/region where all the resources should be deployed. (lower case, without spaces = Functions regions notation)
* `performance_profile` - (Optional) The performance profile to used for opinionated defaults for generated resources (low/medium/high).
* `prefix` - (Optional) The prefix used by every resource name.
* `resource_group_name` - (Optional) The name of the resource group in which all resources shall be created.

## Attribute Reference
The following attributes are exported:
* `application` - The (shortened) name of the application for which the resources are created. This name shall be used for creating postpending individual resource names.
  **Note:** The `environment` and `application` fields are directly extracted from the terraform workspace name. The workspace name is expected to be in the form of `<environment>-_-<application>` so `dev-_-tosa` would lead to `application : tosa` and `environment : dev`
* `common_tags` - The default set of tags to be added to all resources.
* `environment` - The environment name for which the resources are created.
* `keyvault` - The id of the key vault used for storing credentials.
* `location` - The location/ region where all the resources should be deployed. (lower case, without spaces = Functions regions notation).
* `performance_map` - The map of opinionated parameter defaults in individual components based on the active environment. See [detailed description](#performance-profile) for further information.
* `prefix` - The prefix used by every resource name.
* `resource_group_name` - The name of the resource group in which all resources shall be created.



## Details
### Performance Profile
The performance profile seeks to give sensible defaults for parameters such as SKUs, but also feature flags such as enabling the audit logging in SQL databases. Naturally these values may differ based on the environment (e.g. while it might be perfectly fine to use the developer version of Azure API Management in DEV without SLAs, such a parameterization might not be chosen for the PROD environment. In order to accommodate for this three "flavors" of environments are currently specified: `low`, `medium`, `high`. Based on the environment type the flavor is chosen as follows:

| Environment | Performance Profile |
|:-----------:|:-------------------:|
|     dev     |         low         |
|    prod     |        high         |
|   *else*    |       medium        |

Each flavor defines a map, which specifies values for each well known component type as follows:
``` json
    low : {
      db_sqlserver : {
        sku_name : "GP_S_Gen5_1"
        max_size_gb : 2
        min_capacity : 0.5
        audit_enabled : false
      }
      low-container : {
        memory : 1
        vCPU : 1
      }
      high-container : {
        memory : 2
        vCPU : 2
      }
      container-reg : {
        sku : "Standard"
      }
      storage-account : {
        access : "hot"
        redundancy : "LRS"
      }
    }
```

## Link
latest version in [GIT](./modules/meta_configuration)