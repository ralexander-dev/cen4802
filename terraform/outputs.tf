output "namespace" {
  description = "Namespace the application is deployed to."
  value       = kubernetes_namespace_v1.app.metadata[0].name
}

output "backend_service_name" {
  description = "Backend Service name."
  value       = module.backend.service_name
}

output "backend_service_port" {
  description = "Backend Service port."
  value       = module.backend.service_port
}

output "frontend_service_name" {
  description = "Frontend Service name."
  value       = module.frontend.service_name
}

output "frontend_service_port" {
  description = "Frontend Service port."
  value       = module.frontend.service_port
}

output "app_url" {
  description = "URL of the application through the ingress."
  value       = "http://${module.ingress.app_host}"
}

output "grafana_url" {
  description = "URL of Grafana through the ingress."
  value       = module.ingress.grafana_host == null ? null : "http://${module.ingress.grafana_host}"
}

output "prometheus_url" {
  description = "URL of Prometheus through the ingress."
  value       = module.ingress.prometheus_host == null ? null : "http://${module.ingress.prometheus_host}"
}
