module "simple_demo" {
  source = "../../prefect-deployment" 

  flow_name       = "HelloFlow"
  deployment_name = "HelloDeployment"

  entrypoint = "flows/hello.py:hello_flow"

  work_pool_name = var.work_pool_name

  parameters = {
    name = "Demo User"
  }
}

module "scheduled_demo" {
  source = "../../prefect-deployment"

  flow_name       = "ScheduledFlow"
  deployment_name = "ScheduledDeployment"

  entrypoint = "flows/schedule.py:schedule_flow"

  work_pool_name = var.work_pool_name
  cron           = "0 9 * * *"   # 9 AM daily
}