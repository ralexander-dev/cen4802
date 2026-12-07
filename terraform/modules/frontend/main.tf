locals {
  name   = "frontend"
  port   = 3000
  labels = { app = local.name }
}

resource "kubernetes_deployment_v1" "frontend" {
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

          # Server-side data fetching goes straight to the backend Service
          env {
            name  = "API_URL"
            value = var.api_url
          }

          readiness_probe {
            tcp_socket {
              port = local.port
            }
            initial_delay_seconds = 5
            period_seconds        = 5
          }

          liveness_probe {
            tcp_socket {
              port = local.port
            }
            initial_delay_seconds = 15
            period_seconds        = 10
          }

          resources {
            requests = {
              cpu    = "100m"
              memory = "128Mi"
            }
            limits = {
              memory = "256Mi"
            }
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "frontend" {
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
