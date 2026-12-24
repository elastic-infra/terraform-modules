<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Information

Generate consistent names and tags. This is a lightweight, output-compatible subset of
[cloudposse/label/null](https://github.com/cloudposse/terraform-null-label) 0.25.0 (Apache License 2.0).

Terraform creates graph nodes for every variable, local and output of every module call, whether or not
they are used. A label is called hundreds of times in a large root module, so this module keeps the number
of them small.

### Usage

Declare one parent label per module, and derive the others from its `context` output.
Do not build the `context` object by hand.

```hcl
module "label" {
  source = "github.com/elastic-infra/terraform-modules//aws/label?ref=vX.Y.Z"

  namespace = "myproject"
  stage     = "dev"
  name      = "web"
}

module "tg_label" {
  source   = "github.com/elastic-infra/terraform-modules//aws/label?ref=vX.Y.Z"
  for_each = toset(["internal", "external"])

  context         = module.label.context
  attributes      = [each.key]
  id_length_limit = 32
}
```

### Differences from cloudposse/label/null

`id`, `id_full`, `name` and `tags` have the same values for the same inputs, except that:

- Other outputs are not supported. Use `tags.Environment` instead of `environment`, for example.
- `enabled`, `additional_tag_map`, `descriptor_formats`, `labels_as_tags` and `label_key_case` are not supported.
  They are ignored when they are in `context`.
- `label_value_case` supports only `lower` and `none`. Other values are an error.
- `id_length_limit` is not validated. Set 0 or a value of 6 or more.
- `context` does not contain the unsupported attributes, so it cannot be passed to cloudposse/label/null.
  Replace a parent label and its children at the same time. The reverse, passing the `context` of
  cloudposse/label/null to this module, works.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.3 |

## Providers

No providers.

## Modules

No modules.

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_attributes"></a> [attributes](#input\_attributes) | ID element. Appended to the `attributes` of `context` and joined by `delimiter` | `list(string)` | `null` | no |
| <a name="input_context"></a> [context](#input\_context) | `context` output of the parent label. The other variables override it, except that `attributes` are appended and `tags` are merged | <pre>object({<br/>    namespace           = optional(string)<br/>    tenant              = optional(string)<br/>    environment         = optional(string)<br/>    stage               = optional(string)<br/>    name                = optional(string)<br/>    attributes          = optional(list(string), [])<br/>    delimiter           = optional(string, "-")<br/>    label_order         = optional(list(string), [])<br/>    id_length_limit     = optional(number, 0)<br/>    regex_replace_chars = optional(string, "/[^-a-zA-Z0-9]/")<br/>    label_value_case    = optional(string, "lower")<br/>    tags                = optional(map(string), {})<br/>  })</pre> | `{}` | no |
| <a name="input_delimiter"></a> [delimiter](#input\_delimiter) | Delimiter between ID elements. Defaults to `-` | `string` | `null` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | ID element. Usually an environment name such as `dev`, or a region | `string` | `null` | no |
| <a name="input_id_length_limit"></a> [id\_length\_limit](#input\_id\_length\_limit) | Maximum length of `id`, 6 or more. 0 means unlimited. Defaults to 0 | `number` | `null` | no |
| <a name="input_label_order"></a> [label\_order](#input\_label\_order) | Order of the ID elements in `id`. Defaults to `["namespace", "environment", "stage", "name", "attributes"]` | `list(string)` | `null` | no |
| <a name="input_label_value_case"></a> [label\_value\_case](#input\_label\_value\_case) | Letter case of the ID elements, `lower` or `none` (no conversion). Defaults to `lower` | `string` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | ID element. Usually a component name | `string` | `null` | no |
| <a name="input_namespace"></a> [namespace](#input\_namespace) | ID element. Usually a project name | `string` | `null` | no |
| <a name="input_regex_replace_chars"></a> [regex\_replace\_chars](#input\_regex\_replace\_chars) | Characters matching this regular expression are removed from the ID elements. Defaults to `/[^-a-zA-Z0-9]/` | `string` | `null` | no |
| <a name="input_stage"></a> [stage](#input\_stage) | ID element. Usually an environment name such as `dev` | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Additional tags. They take precedence over the generated tags | `map(string)` | `null` | no |
| <a name="input_tenant"></a> [tenant](#input\_tenant) | ID element. Not in the default `label_order` | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_context"></a> [context](#output\_context) | Merged inputs, to be passed to the `context` of child labels |
| <a name="output_id"></a> [id](#output\_id) | Labels joined by `delimiter` in `label_order`, limited to `id_length_limit` characters |
| <a name="output_id_full"></a> [id\_full](#output\_id\_full) | `id` not limited in length |
| <a name="output_name"></a> [name](#output\_name) | Normalized `name` |
| <a name="output_tags"></a> [tags](#output\_tags) | `tags` merged with the tags generated from the labels. The `Name` tag is `id` |

<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
