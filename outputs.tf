output "virtual_machine_scale_set_packet_captures_id" {
  description = "Map of id values across all virtual_machine_scale_set_packet_captures, keyed the same as var.virtual_machine_scale_set_packet_captures except keys with no id are omitted"
  value       = { for k, v in azurerm_virtual_machine_scale_set_packet_capture.virtual_machine_scale_set_packet_captures : k => v.id if v.id != null && length(v.id) > 0 }
}
output "virtual_machine_scale_set_packet_captures_filter" {
  description = "Map of filter values across all virtual_machine_scale_set_packet_captures, keyed the same as var.virtual_machine_scale_set_packet_captures except keys with no filter are omitted"
  value       = { for k, v in azurerm_virtual_machine_scale_set_packet_capture.virtual_machine_scale_set_packet_captures : k => v.filter if v.filter != null && length(v.filter) > 0 }
}
output "virtual_machine_scale_set_packet_captures_machine_scope" {
  description = "Map of machine_scope values across all virtual_machine_scale_set_packet_captures, keyed the same as var.virtual_machine_scale_set_packet_captures except keys with no machine_scope are omitted"
  value       = { for k, v in azurerm_virtual_machine_scale_set_packet_capture.virtual_machine_scale_set_packet_captures : k => one(v.machine_scope) if v.machine_scope != null && length(v.machine_scope) > 0 }
}
output "virtual_machine_scale_set_packet_captures_maximum_bytes_per_packet" {
  description = "Map of maximum_bytes_per_packet values across all virtual_machine_scale_set_packet_captures, keyed the same as var.virtual_machine_scale_set_packet_captures except keys with no maximum_bytes_per_packet are omitted"
  value       = { for k, v in azurerm_virtual_machine_scale_set_packet_capture.virtual_machine_scale_set_packet_captures : k => v.maximum_bytes_per_packet if v.maximum_bytes_per_packet != null }
}
output "virtual_machine_scale_set_packet_captures_maximum_bytes_per_session" {
  description = "Map of maximum_bytes_per_session values across all virtual_machine_scale_set_packet_captures, keyed the same as var.virtual_machine_scale_set_packet_captures except keys with no maximum_bytes_per_session are omitted"
  value       = { for k, v in azurerm_virtual_machine_scale_set_packet_capture.virtual_machine_scale_set_packet_captures : k => v.maximum_bytes_per_session if v.maximum_bytes_per_session != null }
}
output "virtual_machine_scale_set_packet_captures_maximum_capture_duration_in_seconds" {
  description = "Map of maximum_capture_duration_in_seconds values across all virtual_machine_scale_set_packet_captures, keyed the same as var.virtual_machine_scale_set_packet_captures except keys with no maximum_capture_duration_in_seconds are omitted"
  value       = { for k, v in azurerm_virtual_machine_scale_set_packet_capture.virtual_machine_scale_set_packet_captures : k => v.maximum_capture_duration_in_seconds if v.maximum_capture_duration_in_seconds != null }
}
output "virtual_machine_scale_set_packet_captures_name" {
  description = "Map of name values across all virtual_machine_scale_set_packet_captures, keyed the same as var.virtual_machine_scale_set_packet_captures except keys with no name are omitted"
  value       = { for k, v in azurerm_virtual_machine_scale_set_packet_capture.virtual_machine_scale_set_packet_captures : k => v.name if v.name != null && length(v.name) > 0 }
}
output "virtual_machine_scale_set_packet_captures_network_watcher_id" {
  description = "Map of network_watcher_id values across all virtual_machine_scale_set_packet_captures, keyed the same as var.virtual_machine_scale_set_packet_captures except keys with no network_watcher_id are omitted"
  value       = { for k, v in azurerm_virtual_machine_scale_set_packet_capture.virtual_machine_scale_set_packet_captures : k => v.network_watcher_id if v.network_watcher_id != null && length(v.network_watcher_id) > 0 }
}
output "virtual_machine_scale_set_packet_captures_storage_location" {
  description = "Map of storage_location values across all virtual_machine_scale_set_packet_captures, keyed the same as var.virtual_machine_scale_set_packet_captures except keys with no storage_location are omitted"
  value       = { for k, v in azurerm_virtual_machine_scale_set_packet_capture.virtual_machine_scale_set_packet_captures : k => one(v.storage_location) if v.storage_location != null && length(v.storage_location) > 0 }
}
output "virtual_machine_scale_set_packet_captures_virtual_machine_scale_set_id" {
  description = "Map of virtual_machine_scale_set_id values across all virtual_machine_scale_set_packet_captures, keyed the same as var.virtual_machine_scale_set_packet_captures except keys with no virtual_machine_scale_set_id are omitted"
  value       = { for k, v in azurerm_virtual_machine_scale_set_packet_capture.virtual_machine_scale_set_packet_captures : k => v.virtual_machine_scale_set_id if v.virtual_machine_scale_set_id != null && length(v.virtual_machine_scale_set_id) > 0 }
}

