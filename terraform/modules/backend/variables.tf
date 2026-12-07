variable "namespace" {
  description = "Namespace to deploy the backend into."
  type        = string
}

variable "image" {
  description = "Backend container image."
  type        = string
}

variable "replicas" {
  description = "Number of backend pods."
  type        = number
}

variable "enable_pod_monitor" {
  description = "Create a Prometheus Operator PodMonitor."
  type        = bool
}

variable "monitoring_namespace" {
  description = "Namespace where the PodMonitor is created."
  type        = string
}

variable "monitoring_release_label" {
  description = "Value of the `release` label Prometheus uses to select PodMonitors."
  type        = string
}
