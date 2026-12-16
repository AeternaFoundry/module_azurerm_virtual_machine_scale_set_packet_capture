variable "virtual_machine_scale_set_packet_captures" {
  description = <<EOT
Map of virtual_machine_scale_set_packet_captures, attributes below
Required:
    - name
    - network_watcher_id
    - virtual_machine_scale_set_id
    - storage_location (block):
        - file_path (optional)
        - storage_account_id (optional)
Optional:
    - maximum_bytes_per_packet
    - maximum_bytes_per_session
    - maximum_capture_duration_in_seconds
    - filter (block):
        - local_ip_address (optional)
        - local_port (optional)
        - protocol (required)
        - remote_ip_address (optional)
        - remote_port (optional)
    - machine_scope (block):
        - exclude_instance_ids (optional)
        - include_instance_ids (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name                                = string
    network_watcher_id                  = string
    virtual_machine_scale_set_id        = string
    maximum_bytes_per_packet            = optional(number)
    maximum_bytes_per_session           = optional(number)
    maximum_capture_duration_in_seconds = optional(number)
    storage_location = object({
      file_path          = optional(string)
      storage_account_id = optional(string)
    })
    filter = optional(list(object({
      local_ip_address  = optional(string)
      local_port        = optional(string)
      protocol          = string
      remote_ip_address = optional(string)
      remote_port       = optional(string)
    })))
    machine_scope = optional(object({
      exclude_instance_ids = optional(list(string))
      include_instance_ids = optional(list(string))
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_scale_set_packet_captures : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_scale_set_packet_captures : (
        can(regex("^(/[^/]+/[^/]+)+$", v.network_watcher_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_scale_set_packet_captures : (
        (can(regex("^(/[^/]+/[^/]+)+$", v.virtual_machine_scale_set_id)))
      )
    ])
    error_message = "any of: must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_scale_set_packet_captures : (
        v.maximum_capture_duration_in_seconds == null || (v.maximum_capture_duration_in_seconds >= 1 && v.maximum_capture_duration_in_seconds <= 18000)
      )
    ])
    error_message = "must be between 1 and 18000"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_scale_set_packet_captures : (
        v.storage_location.file_path == null || (can(regex("^(.)+.cap$", v.storage_location.file_path)))
      )
    ])
    error_message = "must end with extension name '.cap'"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_scale_set_packet_captures : (
        v.storage_location.storage_account_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.storage_location.storage_account_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_scale_set_packet_captures : (
        v.filter == null || alltrue([for item in v.filter : (contains(["Any", "TCP", "UDP"], item.protocol))])
      )
    ])
    error_message = "must be one of: \"Any\", \"TCP\", \"UDP\""
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_scale_set_packet_captures : (
        v.machine_scope == null || (v.machine_scope.exclude_instance_ids == null || (alltrue([for x in v.machine_scope.exclude_instance_ids : length(x) > 0])))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_scale_set_packet_captures : (
        v.machine_scope == null || (v.machine_scope.include_instance_ids == null || (alltrue([for x in v.machine_scope.include_instance_ids : length(x) > 0])))
      )
    ])
    error_message = "must not be empty"
  }
}

