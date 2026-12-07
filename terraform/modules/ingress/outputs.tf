output "app_host" {
  value = var.app_host
}

output "grafana_host" {
  value = var.enable_monitoring_ingress ? var.grafana_host : null
}

output "prometheus_host" {
  value = var.enable_monitoring_ingress ? var.prometheus_host : null
}
