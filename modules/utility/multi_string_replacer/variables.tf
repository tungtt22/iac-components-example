variable "input" {
  type        = string
  description = "A string containing placeholders in the format `{placeholder}`"
}

variable "map" {
  description = "The map to used for replacing placeholders "
  type        = map(string)
}

variable "make_lowercase" {
  description = "Controls whether the string is converted to lowercase; defaults to `false`"
  default     = false
  type        = bool
}
