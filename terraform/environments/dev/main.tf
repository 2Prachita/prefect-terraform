terraform {
  required_providers {
    prefect = {
      source = "PrefectHQ/prefect"
      #version = 
    }
  }
}

# ------------------------------------------
# Provider (use env vars)
# ------------------------------------------
provider "prefect" {}

# ------------------------------------------
# Simple Deployment (Single Flow)
# ------------------------------------------
module "simple_deployment" {
  source = "../../modules/deployments/examples"

  work_pool_name = local.work_pool_name
}

# ------------------------------------------
# Job Deployment (Multi-step)
# ------------------------------------------
module "job_demo" {
  source = "../../modules/jobs/flow-completion-demo-jobs"

  work_pool_name = local.work_pool_name
}