locals {
  value = join("\n", [ // actual algorithm found in : https://stackoverflow.com/questions/67375029/terraform-replacing-multiple-substrings-in-a-string
    for line in split("\n", var.input) :
    format(
      replace(line, "/{(${join("|", keys(var.map))})}/", "%s"),
      [
        for value in flatten(regexall("{(${join("|", keys(var.map))})}", line)) : var.map[value]
      ]...
    )
  ])
}
