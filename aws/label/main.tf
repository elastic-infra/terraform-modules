/**
* ## Information
*
* Generate consistent names and tags. This is a lightweight, output-compatible subset of
* [cloudposse/label/null](https://github.com/cloudposse/terraform-null-label) 0.25.0 (Apache License 2.0).
*
* Terraform creates graph nodes for every variable, local and output of every module call, whether or not
* they are used. A label is called hundreds of times in a large root module, so this module keeps the number
* of them small.
*
* ### Usage
*
* Declare one parent label per module, and derive the others from its `context` output.
* Do not build the `context` object by hand.
*
* ```hcl
* module "label" {
*   source = "github.com/elastic-infra/terraform-modules//aws/label?ref=vX.Y.Z"
*
*   namespace = "myproject"
*   stage     = "dev"
*   name      = "web"
* }
*
* module "tg_label" {
*   source   = "github.com/elastic-infra/terraform-modules//aws/label?ref=vX.Y.Z"
*   for_each = toset(["internal", "external"])
*
*   context         = module.label.context
*   attributes      = [each.key]
*   id_length_limit = 32
* }
* ```
*
* ### Differences from cloudposse/label/null
*
* `id`, `id_full`, `name` and `tags` have the same values for the same inputs, except that:
*
* - Other outputs are not supported. Use `tags.Environment` instead of `environment`, for example.
* - `enabled`, `additional_tag_map`, `descriptor_formats`, `labels_as_tags` and `label_key_case` are not supported.
*   They are ignored when they are in `context`.
* - `label_value_case` supports only `lower` and `none`. Other values are an error.
* - `id_length_limit` is not validated. Set 0 or a value of 6 or more.
* - `context` does not contain the unsupported attributes, so it cannot be passed to cloudposse/label/null.
*   Replace a parent label and its children at the same time. The reverse, passing the `context` of
*   cloudposse/label/null to this module, works.
*/

locals {
  # Raw inputs, not normalized values, so that a child label can override how they are normalized
  context = {
    namespace           = var.namespace == null ? var.context.namespace : var.namespace
    tenant              = var.tenant == null ? var.context.tenant : var.tenant
    environment         = var.environment == null ? var.context.environment : var.environment
    stage               = var.stage == null ? var.context.stage : var.stage
    name                = var.name == null ? var.context.name : var.name
    attributes          = compact(distinct(concat(var.context.attributes, coalesce(var.attributes, []))))
    delimiter           = var.delimiter == null ? var.context.delimiter : var.delimiter
    label_order         = coalescelist(coalesce(var.label_order, var.context.label_order), ["namespace", "environment", "stage", "name", "attributes"])
    id_length_limit     = var.id_length_limit == null ? var.context.id_length_limit : var.id_length_limit
    regex_replace_chars = coalesce(var.regex_replace_chars, var.context.regex_replace_chars)
    label_value_case    = coalesce(var.label_value_case, var.context.label_value_case)
    tags                = merge(var.context.tags, var.tags)
  }

  labels = {
    for label, values in {
      namespace   = [local.context.namespace]
      tenant      = [local.context.tenant]
      environment = [local.context.environment]
      stage       = [local.context.stage]
      name        = [local.context.name]
      attributes  = local.context.attributes
      } : label => join(label == "attributes" ? local.context.delimiter : "", compact(distinct([
        for value in [
          for v in values : v == null ? "" : replace(v, local.context.regex_replace_chars, "")
        ] : { lower = lower(value), none = value }[local.context.label_value_case]
    ])))
  }

  id_full = join(local.context.delimiter, compact([for label in local.context.label_order : local.labels[label]]))

  # When id_full is too long, replace its tail with the first 5 characters of its hash
  id = local.context.id_length_limit == 0 || length(local.id_full) <= local.context.id_length_limit ? local.id_full : substr(join("", [
    local.context.id_length_limit <= 5 + length(local.context.delimiter) ? "" : join("", [
      trimsuffix(
        substr(local.id_full, 0, local.context.id_length_limit - 5 - length(local.context.delimiter)),
        local.context.delimiter,
      ),
      local.context.delimiter,
    ]),
    # The suffix keeps enough characters even if regex_replace_chars removes digits
    replace("${md5(local.id_full)}qrstuvwxyz", local.context.regex_replace_chars, ""),
  ]), 0, local.context.id_length_limit)
}
