variable "bastion_host_lookup" {
  description = <<EOT
Map of bastion_host_lookup, attributes below
Required:
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.bastion_host_lookup : (
        (can(regex("^[A-Za-z0-9][a-zA-Z0-9_.-]+[a-zA-Z0-9_]$", v.name))) && (length(v.name) >= 1 && length(v.name) <= 80)
      )
    ])
    error_message = "all of: the name must begin with a letter or number, end with a letter, number or underscore, and may contain only letters, numbers, underscores, periods, or hyphens; must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.bastion_host_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bastion_host_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bastion_host_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bastion_host_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bastion_host_lookup : (
        alltrue([for x in v.zones : length(x) > 0])
      )
    ])
    error_message = "must not be empty"
  }
}

