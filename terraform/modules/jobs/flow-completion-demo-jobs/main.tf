module "job_demo" {
  source = "../../prefect-job"

  work_pool_name = var.work_pool_name

  steps = [
    {
      name            = "step1"
      flow_name       = "Step1Flow"
      deployment_name = "Step1Deployment"
      entrypoint      = "flows/step1.py:step1_flow"
    },
    {
      name            = "step2"
      flow_name       = "Step2Flow"
      deployment_name = "Step2Deployment"
      entrypoint      = "flows/step2.py:step2_flow"
    }
  ]
}