resource "kubernetes_deployment_v1" "app" {
  metadata {
    name      = var.name
    namespace = var.namespace

    labels = {
      app = var.name
    }
  }

  spec {
    replicas = var.replicas

    selector {
      match_labels = {
        app = var.name
      }
    }

    template {
      metadata {
        labels = {
          app = var.name
        }
      }

      spec {
        container {
          name  = var.name
          image = var.image

          port {
            container_port = var.container_port
          }

          # Optional but useful for your Go API
          liveness_probe {
            http_get {
              path = "/healthz"
              port = var.container_port
            }

            initial_delay_seconds = 5
            period_seconds        = 10
          }

          readiness_probe {
            http_get {
              path = "/healthz"
              port = var.container_port
            }

            initial_delay_seconds = 5
            period_seconds        = 5
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "app" {
  metadata {
    name      = var.name
    namespace = var.namespace
  }

  spec {
    type = "NodePort"

    selector = {
      app = var.name
    }

    port {
      port        = var.service_port
      target_port = var.container_port
      node_port   = var.node_port
      protocol    = "TCP"
    }
  }
}