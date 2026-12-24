variable "container_name" {
  description = "Name of the container"
  type        = string
}

variable "container_image" {
  description = "Image used to start the container"
  type        = string
}

variable "container_memory" {
  description = "Hard limit of memory in MiB"
  type        = number
  default     = null
}

variable "container_memory_reservation" {
  description = "Soft limit of memory in MiB"
  type        = number
  default     = null
}

variable "port_mappings" {
  description = "Port mappings"
  type = list(object({
    containerPort = number
    hostPort      = optional(number)
    protocol      = optional(string)
    name          = optional(string)
    appProtocol   = optional(string)
  }))
  default = null
}

variable "healthcheck" {
  description = "Health check"
  type = object({
    command     = list(string)
    interval    = optional(number)
    retries     = optional(number)
    startPeriod = optional(number)
    timeout     = optional(number)
  })
  default = null
}

variable "container_cpu" {
  description = "Number of CPU units to reserve for the container"
  type        = number
  default     = 0
}

variable "essential" {
  description = "Whether to stop the task when this container stops"
  type        = bool
  default     = true
}

variable "entrypoint" {
  description = "Entry point passed to the container"
  type        = list(string)
  default     = null
}

variable "command" {
  description = "Command passed to the container"
  type        = list(string)
  default     = null
}

variable "environment" {
  description = "Environment variables as a list of `name` and `value`. Ignored when `map_environment` is set"
  type = list(object({
    name  = string
    value = string
  }))
  default = null
}

variable "map_environment" {
  description = "Environment variables as a map"
  type        = map(string)
  default     = null
}

variable "map_secrets" {
  description = "Secrets as a map of environment variable name to ARN of the SSM parameter or Secrets Manager secret"
  type        = map(string)
  default     = null
}

variable "environment_files" {
  description = "Files on Amazon S3 containing environment variables"
  type = list(object({
    type  = string
    value = string
  }))
  default = null
}

variable "secrets" {
  description = "Secrets as a list of `name` and `valueFrom`. Ignored when `map_secrets` is set"
  type = list(object({
    name      = string
    valueFrom = string
  }))
  default = null
}

variable "readonly_root_filesystem" {
  description = "Whether to make the root filesystem read-only"
  type        = bool
  default     = false
}

variable "log_configuration" {
  description = "Log configuration"
  type = object({
    logDriver = string
    options   = optional(map(string))
    secretOptions = optional(list(object({
      name      = string
      valueFrom = string
    })))
  })
  default = null
}

variable "firelens_configuration" {
  description = "FireLens configuration. When it is set, `user` is always `0`"
  type = object({
    options = optional(map(string))
    type    = string
  })
  default = null
}

variable "mount_points" {
  description = "Mount points of the volumes"
  type = list(object({
    containerPath = optional(string)
    readOnly      = optional(bool)
    sourceVolume  = optional(string)
  }))
  default = null
}

variable "ulimits" {
  description = "Ulimits"
  type = list(object({
    hardLimit = number
    name      = string
    softLimit = number
  }))
  default = null
}

variable "user" {
  description = "User to run as inside the container"
  type        = string
  default     = null
}

variable "container_depends_on" {
  description = "Dependencies on other containers for startup and shutdown"
  type = list(object({
    condition     = string
    containerName = string
  }))
  default = null
}

variable "docker_labels" {
  description = "Docker labels"
  type        = map(string)
  default     = null
}

variable "stop_timeout" {
  description = "Seconds to wait before the container is killed when it does not exit on its own"
  type        = number
  default     = null
}
