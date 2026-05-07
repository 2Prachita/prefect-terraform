variable "work_pool_name" {
  type = string
}

variable "steps" {
  type = list(object({
    name            = string
    flow_name       = string
    deployment_name = string
    entrypoint      = string
  }))
}