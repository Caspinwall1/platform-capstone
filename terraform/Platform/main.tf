# -----------------------------------------------------------------------------
# Resource 1: Namespace
# -----------------------------------------------------------------------------
resource "kubernetes_namespace_v1" "public" {
  metadata {
    name = "public"
  }
}



# -----------------------------------------------------------------------------
# Resource 2: Deployment
# -----------------------------------------------------------------------------
resource "kubernetes_deployment_v1" "capstone_api" {
  metadata {
    name      = "capstone-api"
    namespace = kubernetes_namespace_v1.public.metadata[0].name
    labels = {
      app = "capstone-api"
    }
  }

  spec {
    replicas = var.replica_count

    # Must match pod template labels
    selector {
      match_labels = {
        app = "capstone-api"
      }
    }

    template {
      metadata {
        labels = {
          app = "capstone-api"
        }
      }

      spec {
        container {
          name  = "capstone-api"
          image = "ghcr.io/caspinwall1/capstone-api:0.1.0"

          port {
            container_port = var.container_port
          }
        }
      }
    }
  }
}

# -----------------------------------------------------------------------------
# Resource 3: Service (NodePort)
# -----------------------------------------------------------------------------
resource "kubernetes_service_v1" "capstone_api" {
  metadata {
    name      = "capstone-api"
    namespace = kubernetes_namespace_v1.public.metadata[0].name
  }

  spec {
    type = "NodePort"

    # Must match Deployment pod labels
    selector = {
      app = "capstone-api"
    }

    port {
      port        = 80                 # Service port
      target_port = 8080               # Container port
      node_port   = var.container_port # Fixed node port required by assignment
      protocol    = "TCP"
    }
  }
}