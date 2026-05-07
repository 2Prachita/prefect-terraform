terraform {
  required_providers {
    prefect = {
      source = "PrefectHQ/prefect"
    }
  }
}

resource "prefect_flow" "flow" {
  name = var.flow_name
}

resource "prefect_deployment" "deployment" {
  name    = var.deployment_name
  flow_id = prefect_flow.flow.id

  entrypoint = var.entrypoint

  work_pool_name = var.work_pool_name

  tags = ["demo"]

  parameters = var.parameters != null ? jsonencode(var.parameters) : null
}

resource "prefect_deployment_schedule" "schedule" {
  count = var.cron != null ? 1 : 0

  deployment_id = prefect_deployment.deployment.id

  cron     = var.cron
  timezone = "UTC"

  active = true
}