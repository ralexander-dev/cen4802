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

variable "frontend_image" {
  description = "Frontend container image."
  type        = string
  default     = "ghcr.io/ralexander-dev/cen4802-frontend:latest"
}

variable "frontend_replicas" {
  description = "Number of frontend pods."
  type        = number
  default     = 1
}

variable "ingress_class_name" {
  description = "IngressClass served by the ingress controller (minikube ingress addon: nginx)."
  type        = string
  default     = "nginx"
}

variable "app_host" {
  description = "Hostname serving the frontend (/) and backend API (/api)."
  type        = string
  default     = "cen4802.local"
}

variable "enable_monitoring_ingress" {
  description = "Expose the separately installed Grafana and Prometheus through the ingress."
  type        = bool
  default     = true
}

variable "grafana_host" {
  description = "Hostname serving Grafana."
  type        = string
  default     = "grafana.cen4802.local"
}

variable "grafana_service_name" {
  description = "Grafana Service name in the monitoring namespace."
  type        = string
  default     = "monitoring-grafana"
}

variable "grafana_service_port" {
  description = "Grafana Service port."
  type        = number
  default     = 80
}

variable "prometheus_host" {
  description = "Hostname serving Prometheus."
  type        = string
  default     = "prometheus.cen4802.local"
}

variable "prometheus_service_name" {
  description = "Prometheus Service name in the monitoring namespace."
  type        = string
  default     = "monitoring-kube-prometheus-prometheus"
}

variable "prometheus_service_port" {
  description = "Prometheus Service port."
  type        = number
  default     = 9090
}
