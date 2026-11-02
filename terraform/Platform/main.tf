# -----------------------------------------------------------------------------
# Resource 1: Namespace
# -----------------------------------------------------------------------------
resource "kubernetes_namespace_v1" "public" {
  metadata {
    name = "public"
  }
}

# -----------------------------------------------------------------------------
# Resource 2: Application Module
# -----------------------------------------------------------------------------
module "app" {
  source = "../modules/app"

  name      = "capstone-api"
  namespace = kubernetes_namespace_v1.public.metadata[0].name

  image    = "ghcr.io/caspinwall1/capstone-api:0.1.0"
  replicas = var.replica_count
#might need to change the container port to 30080
  container_port = 8080
  service_port   = 80
  node_port      = 30080
}

# -----------------------------------------------------------------------------
# Resource Migration: Existing Deployment -> Module
# -----------------------------------------------------------------------------
moved {
  from = kubernetes_deployment_v1.capstone_api
  to   = module.app.kubernetes_deployment_v1.app
}

# -----------------------------------------------------------------------------
# Resource Migration: Existing Service -> Module
# -----------------------------------------------------------------------------
moved {
  from = kubernetes_service_v1.capstone_api
  to   = module.app.kubernetes_service_v1.app
}