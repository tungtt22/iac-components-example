variable "environment" {
  description = "Specifies the type of environment. Must be one of the values in [`low`, `medium`, `high`]."
  type        = string
  validation {
    condition     = contains(["low", "medium", "high"], var.environment)
    error_message = "Must be one of the values in [`low`, `medium`, `high`]."
  }
}
