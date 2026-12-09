variable "storage_table_lookup" {
  description = <<EOT
Map of storage_table_lookup, attributes below
Required:
    - name
    - storage_account_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name               = string
    storage_account_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_table_lookup : (
        (can(regex("^[A-Za-z][A-Za-z0-9]{2,62}$", v.name)))
      )
    ])
    error_message = "all of: cannot begin with a numeric character, only alphanumeric characters are allowed and must be between 3 and 63 characters long (1 further check(s) enforced by the provider, not mirrored here)"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

