# multi_string_replacer
Provides a utility component for replacing placeholders in a string with values based on a dictionary.

## Example Usage
``` terraform
module "replace" {
  source = "./modules/utility/multi_string_replacer"
  input  = "Hello {name}, my favorite food is {food} I'd like to eat {food} and sleep. Oh and I really like {food}. Best, {name}."
  map    = {
    food = "Sushi"
    name = "Testian" 
  }
}

output "replace" {
  value = module.replace.value // replace {food} by Sushi and {name} by Testian as given by the map.
  // results in "Hello Testian, my favorite food is Sushi I'd like to eat Sushi and sleep. Oh and I really like Sushi. Best, Testian."
}

```

## Argument Reference
The following arguments are supported:
* `input` - (Required) A string containing placeholders in the format `{placeholder}`
* `map` - (Required) The map to used for replacing placeholders 
---
* `make_lowercase` - (Optional) Controls whether the string is converted to lowercase; defaults to `false`

## Attribute Reference
The following attributes are exported:
* `value` - The resulting string after replacement of the placeholders and potential lower-casing.

## Link
latest version in [GIT](./modules/utility/multi_string_replacer)