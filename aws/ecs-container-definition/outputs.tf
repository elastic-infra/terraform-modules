output "json_map_object" {
  description = "Container definition as an object. Pass a list of them to `jsonencode`"
  value       = local.container_definition
}

output "json_map_encoded" {
  description = "Container definition encoded in JSON"
  value       = jsonencode(local.container_definition)
}

output "json_map_encoded_list" {
  description = "JSON list which contains only this container definition"
  value       = jsonencode([local.container_definition])
}
