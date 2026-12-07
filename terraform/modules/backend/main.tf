locals {
  name   = "backend"
  port   = 8080
  labels = { app = local.name }
}

resource "kubernetes_deployment_v1" "backend" {
  metadata {
    name      = local.name
    namespace = var.namespace
    labels    = local.labels
  }

  spec {
    replicas = var.replicas

    selector {
      match_labels = local.labels
    }

    template {
      metadata {
        labels = local.labels
      }

      spec {
        container {
          name              = local.name
          image             = var.image
          image_pull_policy = "Always"

          port {
            name           = "http"
            container_port = local.port
          }

          readiness_probe {
            tcp_socket {
              port = local.port
            }
            initial_delay_seconds = 10
            period_seconds        = 5
          }

          liveness_probe {
            tcp_socket {
              port = local.port
            }
            initial_delay_seconds = 30
            period_seconds        = 10
          }

          resources {
            requests = {
              cpu    = "100m"
              memory = "256Mi"
            }
            limits = {
              memory = "512Mi"
            }
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "backend" {
  metadata {
    name      = local.name
    namespace = var.namespace
    labels    = local.labels
  }

  spec {
    selector = local.labels

    port {
      port        = local.port
      target_port = local.port
    }
  }
}

# Requires the Prometheus Operator CRDs; the cluster must be reachable at plan time
resource "kubernetes_manifest" "pod_monitor" {
  count = var.enable_pod_monitor ? 1 : 0

  manifest = {
    apiVersion = "monitoring.coreos.com/v1"
    kind       = "PodMonitor"
    metadata = {
      name      = local.name
      namespace = var.monitoring_namespace
      labels    = { release = var.monitoring_release_label }
    }
    spec = {
      namespaceSelector = { matchNames = [var.namespace] }
      selector          = { matchLabels = local.labels }
      podMetricsEndpoints = [{
        port = "http"
        path = "/actuator/prometheus"
      }]
    }
  }
}
