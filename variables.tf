variable "dev_center_environment_types" {
  description = <<EOT
Map of dev_center_environment_types, attributes below
Required:
    - dev_center_id
    - name
Optional:
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    dev_center_id = string
    name          = string
    tags          = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dev_center_environment_types : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9-_.]{2,62}$", v.name))
      )
    ])
    error_message = "must start with an alphanumeric character, may contain alphanumeric characters, dashes, underscores or periods and must be between 3 and 63 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.dev_center_environment_types : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

