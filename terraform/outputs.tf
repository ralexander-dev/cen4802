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
