variable "flow_name" {
  type = string
}

variable "deployment_name" {
  type = string
}

variable "entrypoint" {
  type = string
}

variable "work_pool_name" {
  type = string
}

variable "parameters" {
  type    = map(any)
  default = null
}

variable "cron" {
  type    = string
  default = null
}