output "id" {
  description = "Labels joined by `delimiter` in `label_order`, limited to `id_length_limit` characters"
  value       = local.id
}

output "id_full" {
  description = "`id` not limited in length"
  value       = local.id_full
}

output "name" {
  description = "Normalized `name`"
  value       = local.labels.name
}

output "tags" {
  description = "`tags` merged with the tags generated from the labels. The `Name` tag is `id`"
  value = tomap(merge(
    { for label, value in merge(local.labels, { name = local.id }) : title(label) => value if value != "" },
    local.context.tags,
  ))
}

output "context" {
  description = "Merged inputs, to be passed to the `context` of child labels"
  value       = local.context
}
