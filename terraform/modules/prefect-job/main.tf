terraform {
  required_providers {
    prefect = {
      source = "PrefectHQ/prefect"
    }
  }
}

# Create flows
resource "prefect_flow" "steps" {
  for_each = { for step in var.steps : step.name => step }
  name     = each.value.flow_name
}

# Create deployments
resource "prefect_deployment" "steps" {
  for_each = { for step in var.steps : step.name => step }

  name    = each.value.deployment_name
  flow_id = prefect_flow.steps[each.key].id

  entrypoint = each.value.entrypoint

  work_pool_name = var.work_pool_name

  tags = ["demo", "job"]
}