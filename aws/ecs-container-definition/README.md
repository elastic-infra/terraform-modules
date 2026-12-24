<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Information

Generate a container definition of an ECS task definition. This is a lightweight, output-compatible subset of
[cloudposse/ecs-container-definition/aws](https://github.com/cloudposse/terraform-aws-ecs-container-definition) 0.61.2
(Apache License 2.0).

Terraform creates graph nodes for every variable, local and output of every module call, whether or not
they are used, so this module has only the commonly used variables.

### Usage

```hcl
module "container_definition_app" {
  source = "github.com/elastic-infra/terraform-modules//aws/ecs-container-definition?ref=vX.Y.Z"

  container_name  = "app"
  container_image = "${aws_ecr_repository.app.repository_url}:latest"
  map_environment = {
    RAILS_ENV = "production"
  }
}

resource "aws_ecs_task_definition" "app" {
  family = "app"
  container_definitions = jsonencode([
    module.container_definition_app.json_map_object,
  ])
}
```

Merge the parameters that have no variable, with the names in the
[ECS API](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ContainerDefinition.html):

```hcl
container_definitions = jsonencode([
  merge(module.container_definition_app.json_map_object, { startTimeout = 60 }),
])
```

### Differences from cloudposse/ecs-container-definition/aws

The outputs have the same values for the same inputs. The rarely used variables, including the
`container_definition` override, and the `sensitive_*` outputs are not supported.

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
| <a name="input_container_image"></a> [container\_image](#input\_container\_image) | Image used to start the container | `string` | n/a | yes |
| <a name="input_container_name"></a> [container\_name](#input\_container\_name) | Name of the container | `string` | n/a | yes |
| <a name="input_command"></a> [command](#input\_command) | Command passed to the container | `list(string)` | `null` | no |
| <a name="input_container_cpu"></a> [container\_cpu](#input\_container\_cpu) | Number of CPU units to reserve for the container | `number` | `0` | no |
| <a name="input_container_depends_on"></a> [container\_depends\_on](#input\_container\_depends\_on) | Dependencies on other containers for startup and shutdown | <pre>list(object({<br/>    condition     = string<br/>    containerName = string<br/>  }))</pre> | `null` | no |
| <a name="input_container_memory"></a> [container\_memory](#input\_container\_memory) | Hard limit of memory in MiB | `number` | `null` | no |
| <a name="input_container_memory_reservation"></a> [container\_memory\_reservation](#input\_container\_memory\_reservation) | Soft limit of memory in MiB | `number` | `null` | no |
| <a name="input_docker_labels"></a> [docker\_labels](#input\_docker\_labels) | Docker labels | `map(string)` | `null` | no |
| <a name="input_entrypoint"></a> [entrypoint](#input\_entrypoint) | Entry point passed to the container | `list(string)` | `null` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment variables as a list of `name` and `value`. Ignored when `map_environment` is set | <pre>list(object({<br/>    name  = string<br/>    value = string<br/>  }))</pre> | `null` | no |
| <a name="input_environment_files"></a> [environment\_files](#input\_environment\_files) | Files on Amazon S3 containing environment variables | <pre>list(object({<br/>    type  = string<br/>    value = string<br/>  }))</pre> | `null` | no |
| <a name="input_essential"></a> [essential](#input\_essential) | Whether to stop the task when this container stops | `bool` | `true` | no |
| <a name="input_firelens_configuration"></a> [firelens\_configuration](#input\_firelens\_configuration) | FireLens configuration. When it is set, `user` is always `0` | <pre>object({<br/>    options = optional(map(string))<br/>    type    = string<br/>  })</pre> | `null` | no |
| <a name="input_healthcheck"></a> [healthcheck](#input\_healthcheck) | Health check | <pre>object({<br/>    command     = list(string)<br/>    interval    = optional(number)<br/>    retries     = optional(number)<br/>    startPeriod = optional(number)<br/>    timeout     = optional(number)<br/>  })</pre> | `null` | no |
| <a name="input_log_configuration"></a> [log\_configuration](#input\_log\_configuration) | Log configuration | <pre>object({<br/>    logDriver = string<br/>    options   = optional(map(string))<br/>    secretOptions = optional(list(object({<br/>      name      = string<br/>      valueFrom = string<br/>    })))<br/>  })</pre> | `null` | no |
| <a name="input_map_environment"></a> [map\_environment](#input\_map\_environment) | Environment variables as a map | `map(string)` | `null` | no |
| <a name="input_map_secrets"></a> [map\_secrets](#input\_map\_secrets) | Secrets as a map of environment variable name to ARN of the SSM parameter or Secrets Manager secret | `map(string)` | `null` | no |
| <a name="input_mount_points"></a> [mount\_points](#input\_mount\_points) | Mount points of the volumes | <pre>list(object({<br/>    containerPath = optional(string)<br/>    readOnly      = optional(bool)<br/>    sourceVolume  = optional(string)<br/>  }))</pre> | `null` | no |
| <a name="input_port_mappings"></a> [port\_mappings](#input\_port\_mappings) | Port mappings | <pre>list(object({<br/>    containerPort = number<br/>    hostPort      = optional(number)<br/>    protocol      = optional(string)<br/>    name          = optional(string)<br/>    appProtocol   = optional(string)<br/>  }))</pre> | `null` | no |
| <a name="input_readonly_root_filesystem"></a> [readonly\_root\_filesystem](#input\_readonly\_root\_filesystem) | Whether to make the root filesystem read-only | `bool` | `false` | no |
| <a name="input_secrets"></a> [secrets](#input\_secrets) | Secrets as a list of `name` and `valueFrom`. Ignored when `map_secrets` is set | <pre>list(object({<br/>    name      = string<br/>    valueFrom = string<br/>  }))</pre> | `null` | no |
| <a name="input_stop_timeout"></a> [stop\_timeout](#input\_stop\_timeout) | Seconds to wait before the container is killed when it does not exit on its own | `number` | `null` | no |
| <a name="input_ulimits"></a> [ulimits](#input\_ulimits) | Ulimits | <pre>list(object({<br/>    hardLimit = number<br/>    name      = string<br/>    softLimit = number<br/>  }))</pre> | `null` | no |
| <a name="input_user"></a> [user](#input\_user) | User to run as inside the container | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_json_map_encoded"></a> [json\_map\_encoded](#output\_json\_map\_encoded) | Container definition encoded in JSON |
| <a name="output_json_map_encoded_list"></a> [json\_map\_encoded\_list](#output\_json\_map\_encoded\_list) | JSON list which contains only this container definition |
| <a name="output_json_map_object"></a> [json\_map\_object](#output\_json\_map\_object) | Container definition as an object. Pass a list of them to `jsonencode` |

<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
