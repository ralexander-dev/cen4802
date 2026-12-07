# Shared by all application components (backend now, frontend later)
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
