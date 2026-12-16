variable "netapp_backup_policies" {
  description = <<EOT
Map of netapp_backup_policies, attributes below
Required:
    - account_name
    - location
    - name
    - resource_group_name
Optional:
    - daily_backups_to_keep
    - enabled
    - monthly_backups_to_keep
    - tags
    - weekly_backups_to_keep
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    account_name            = string
    location                = string
    name                    = string
    resource_group_name     = string
    daily_backups_to_keep   = optional(number)
    enabled                 = optional(bool)
    monthly_backups_to_keep = optional(number)
    tags                    = optional(map(string))
    weekly_backups_to_keep  = optional(number)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.netapp_backup_policies : (
        can(regex("^[a-zA-Z][-_\\da-zA-Z]{0,63}$", v.name))
      )
    ])
    error_message = "must be between 1 and 64 characters in length and start with letters and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_backup_policies : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_backup_policies : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_backup_policies : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_backup_policies : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_backup_policies : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_backup_policies : (
        can(regex("^[-_\\da-zA-Z]{3,64}$", v.account_name))
      )
    ])
    error_message = "must be between 3 and 64 characters in length and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_backup_policies : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_backup_policies : (
        v.daily_backups_to_keep == null || (v.daily_backups_to_keep >= 2 && v.daily_backups_to_keep <= 1019)
      )
    ])
    error_message = "must be between 2 and 1019"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_backup_policies : (
        v.weekly_backups_to_keep == null || (v.weekly_backups_to_keep >= 0 && v.weekly_backups_to_keep <= 1019)
      )
    ])
    error_message = "must be between 0 and 1019"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_backup_policies : (
        v.monthly_backups_to_keep == null || (v.monthly_backups_to_keep >= 0 && v.monthly_backups_to_keep <= 1019)
      )
    ])
    error_message = "must be between 0 and 1019"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

