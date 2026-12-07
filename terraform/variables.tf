variable "kube_config_path" {
  description = "Path to the kubeconfig file."
  type        = string
  default     = "~/.kube/config"
}

variable "kube_context" {
  description = "Kubeconfig context of the cluster to manage."
  type        = string
  default     = "minikube"
}

variable "namespace" {
  description = "Namespace shared by the application components."
  type        = string
  default     = "cen4802"
}

variable "backend_image" {
  description = "Backend container image."
  type        = string
  default     = "ghcr.io/ralexander-dev/cen4802-backend:latest"
}

variable "backend_replicas" {
  description = "Number of backend pods."
  type        = number
  default     = 3
}

variable "enable_pod_monitor" {
  description = "Create a Prometheus Operator PodMonitor for the backend (requires the monitoring.coreos.com CRDs)."
  type        = bool
  default     = true
}

variable "monitoring_namespace" {
  description = "Namespace where the PodMonitor is created."
  type        = string
  default     = "monitoring"
}

variable "monitoring_release_label" {
  description = "Value of the `release` label Prometheus uses to select PodMonitors."
  type        = string
  default     = "monitoring"
}
