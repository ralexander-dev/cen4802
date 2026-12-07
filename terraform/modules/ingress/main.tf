# Same-origin routing: the browser calls /api on the same host, so no CORS is involved
resource "kubernetes_ingress_v1" "app" {
  metadata {
    name      = "app"
    namespace = var.namespace
  }

  spec {
    ingress_class_name = var.ingress_class_name

    rule {
      host = var.app_host

      http {
        path {
          path      = "/api"
          path_type = "Prefix"
          backend {
            service {
              name = var.backend_service_name
              port {
                number = var.backend_service_port
              }
            }
          }
        }

        path {
          path      = "/"
          path_type = "Prefix"
          backend {
            service {
              name = var.frontend_service_name
              port {
                number = var.frontend_service_port
              }
            }
          }
        }
      }
    }
  }
}

# An Ingress can only reference Services in its own namespace, so Grafana and Prometheus
# each get an Ingress in the monitoring namespace
resource "kubernetes_ingress_v1" "grafana" {
  count = var.enable_monitoring_ingress ? 1 : 0

  metadata {
    name      = "grafana"
    namespace = var.monitoring_namespace
  }

  spec {
    ingress_class_name = var.ingress_class_name

    rule {
      host = var.grafana_host

      http {
        path {
          path      = "/"
          path_type = "Prefix"
          backend {
            service {
              name = var.grafana_service_name
              port {
                number = var.grafana_service_port
              }
            }
          }
        }
      }
    }
  }
}

resource "kubernetes_ingress_v1" "prometheus" {
  count = var.enable_monitoring_ingress ? 1 : 0

  metadata {
    name      = "prometheus"
    namespace = var.monitoring_namespace
  }

  spec {
    ingress_class_name = var.ingress_class_name

    rule {
      host = var.prometheus_host

      http {
        path {
          path      = "/"
          path_type = "Prefix"
          backend {
            service {
              name = var.prometheus_service_name
              port {
                number = var.prometheus_service_port
              }
            }
          }
        }
      }
    }
  }
}
