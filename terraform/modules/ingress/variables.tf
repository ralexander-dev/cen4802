variable "namespace" {
  description = "Namespace of the application Services."
  type        = string
}

variable "ingress_class_name" {
  description = "IngressClass served by the ingress controller."
  type        = string
}

variable "app_host" {
  description = "Hostname serving the frontend (/) and backend API (/api)."
  type        = string
}

variable "frontend_service_name" {
  type = string
}

variable "frontend_service_port" {
  type = number
}

variable "backend_service_name" {
  type = string
}

variable "backend_service_port" {
  type = number
}

variable "enable_monitoring_ingress" {
  description = "Also expose Grafana and Prometheus (installed separately) through the ingress."
  type        = bool
}

variable "monitoring_namespace" {
  description = "Namespace of the Grafana and Prometheus Services."
  type        = string
}

variable "grafana_host" {
  description = "Hostname serving Grafana."
  type        = string
}

variable "grafana_service_name" {
  description = "Grafana Service name."
  type        = string
}

variable "grafana_service_port" {
  description = "Grafana Service port."
  type        = number
}

variable "prometheus_host" {
  description = "Hostname serving Prometheus."
  type        = string
}

variable "prometheus_service_name" {
  description = "Prometheus Service name."
  type        = string
}

variable "prometheus_service_port" {
  description = "Prometheus Service port."
  type        = number
}
