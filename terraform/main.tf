# Shared by all application components (backend and frontend)
resource "kubernetes_namespace_v1" "app" {
  metadata {
    name = var.namespace
  }
}

module "backend" {
  source = "./modules/backend"

  namespace                = kubernetes_namespace_v1.app.metadata[0].name
  image                    = var.backend_image
  replicas                 = var.backend_replicas
  enable_pod_monitor       = var.enable_pod_monitor
  monitoring_namespace     = var.monitoring_namespace
  monitoring_release_label = var.monitoring_release_label
}

module "frontend" {
  source = "./modules/frontend"

  namespace = kubernetes_namespace_v1.app.metadata[0].name
  image     = var.frontend_image
  replicas  = var.frontend_replicas
  api_url   = "http://${module.backend.service_name}:${module.backend.service_port}"
}

module "ingress" {
  source = "./modules/ingress"

  namespace                 = kubernetes_namespace_v1.app.metadata[0].name
  ingress_class_name        = var.ingress_class_name
  app_host                  = var.app_host
  frontend_service_name     = module.frontend.service_name
  frontend_service_port     = module.frontend.service_port
  backend_service_name      = module.backend.service_name
  backend_service_port      = module.backend.service_port
  enable_monitoring_ingress = var.enable_monitoring_ingress
  monitoring_namespace      = var.monitoring_namespace
  grafana_host              = var.grafana_host
  grafana_service_name      = var.grafana_service_name
  grafana_service_port      = var.grafana_service_port
  prometheus_host           = var.prometheus_host
  prometheus_service_name   = var.prometheus_service_name
  prometheus_service_port   = var.prometheus_service_port
}
