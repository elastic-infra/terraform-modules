variable "context" {
  description = "`context` output of the parent label. The other variables override it, except that `attributes` are appended and `tags` are merged"
  type = object({
    namespace           = optional(string)
    tenant              = optional(string)
    environment         = optional(string)
    stage               = optional(string)
    name                = optional(string)
    attributes          = optional(list(string), [])
    delimiter           = optional(string, "-")
    label_order         = optional(list(string), [])
    id_length_limit     = optional(number, 0)
    regex_replace_chars = optional(string, "/[^-a-zA-Z0-9]/")
    label_value_case    = optional(string, "lower")
    tags                = optional(map(string), {})
  })
  default = {}
}

variable "namespace" {
  description = "ID element. Usually a project name"
  type        = string
  default     = null
}

variable "tenant" {
  description = "ID element. Not in the default `label_order`"
  type        = string
  default     = null
}

variable "environment" {
  description = "ID element. Usually an environment name such as `dev`, or a region"
  type        = string
  default     = null
}

variable "stage" {
  description = "ID element. Usually an environment name such as `dev`"
  type        = string
  default     = null
}

variable "name" {
  description = "ID element. Usually a component name"
  type        = string
  default     = null
}

variable "attributes" {
  description = "ID element. Appended to the `attributes` of `context` and joined by `delimiter`"
  type        = list(string)
  default     = null
}

variable "delimiter" {
  description = "Delimiter between ID elements. Defaults to `-`"
  type        = string
  default     = null
}

variable "label_order" {
  description = "Order of the ID elements in `id`. Defaults to `[\"namespace\", \"environment\", \"stage\", \"name\", \"attributes\"]`"
  type        = list(string)
  default     = null
}

variable "id_length_limit" {
  description = "Maximum length of `id`, 6 or more. 0 means unlimited. Defaults to 0"
  type        = number
  default     = null
}

variable "regex_replace_chars" {
  description = "Characters matching this regular expression are removed from the ID elements. Defaults to `/[^-a-zA-Z0-9]/`"
  type        = string
  default     = null
}

variable "label_value_case" {
  description = "Letter case of the ID elements, `lower` or `none` (no conversion). Defaults to `lower`"
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags. They take precedence over the generated tags"
  type        = map(string)
  default     = null
}
