/**
* ## Information
*
* Generate a container definition of an ECS task definition. This is a lightweight, output-compatible subset of
* [cloudposse/ecs-container-definition/aws](https://github.com/cloudposse/terraform-aws-ecs-container-definition) 0.61.2
* (Apache License 2.0).
*
* Terraform creates graph nodes for every variable, local and output of every module call, whether or not
* they are used, so this module has only the commonly used variables.
*
* ### Usage
*
* ```hcl
* module "container_definition_app" {
*   source = "github.com/elastic-infra/terraform-modules//aws/ecs-container-definition?ref=vX.Y.Z"
*
*   container_name  = "app"
*   container_image = "${aws_ecr_repository.app.repository_url}:latest"
*   map_environment = {
*     RAILS_ENV = "production"
*   }
* }
*
* resource "aws_ecs_task_definition" "app" {
*   family = "app"
*   container_definitions = jsonencode([
*     module.container_definition_app.json_map_object,
*   ])
* }
* ```
*
* Merge the parameters that have no variable, with the names in the
* [ECS API](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ContainerDefinition.html):
*
* ```hcl
* container_definitions = jsonencode([
*   merge(module.container_definition_app.json_map_object, { startTimeout = 60 }),
* ])
* ```
*
* ### Differences from cloudposse/ecs-container-definition/aws
*
* The outputs have the same values for the same inputs. The rarely used variables, including the
* `container_definition` override, and the `sensitive_*` outputs are not supported.
*/

locals {
  container_definition = {
    for key, value in {
      name                   = var.container_name
      image                  = var.container_image
      essential              = var.essential
      entryPoint             = var.entrypoint
      command                = var.command
      readonlyRootFilesystem = var.readonly_root_filesystem
      mountPoints            = var.mount_points
      ulimits                = var.ulimits
      user                   = var.firelens_configuration != null ? "0" : var.user
      dependsOn              = var.container_depends_on
      portMappings           = var.port_mappings
      healthCheck            = var.healthcheck
      firelensConfiguration  = var.firelens_configuration
      logConfiguration       = var.log_configuration == null ? null : { for k, v in var.log_configuration : k => v if v != null }
      memory                 = var.container_memory
      memoryReservation      = var.container_memory_reservation
      cpu                    = var.container_cpu
      # Lists are generated from maps to keep them sorted by name
      environment = var.map_environment == null && var.environment == null ? null : [
        for k, v in var.map_environment != null ? var.map_environment : { for e in var.environment : e.name => e.value } :
        { name = k, value = v }
      ]
      environmentFiles = var.environment_files
      secrets = var.map_secrets == null && var.secrets == null ? null : [
        for k, v in var.map_secrets != null ? var.map_secrets : { for s in var.secrets : s.name => s.valueFrom } :
        { name = k, valueFrom = v }
      ]
      dockerLabels = var.docker_labels
      stopTimeout  = var.stop_timeout
    } : key => value if value != null
  }
}
