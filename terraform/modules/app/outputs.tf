output "deployment_name" {
  description = "Name of the Kubernetes Deployment"
  value       = kubernetes_deployment_v1.app.metadata[0].name
}

output "service_name" {
  description = "Name of the Kubernetes Service"
  value       = kubernetes_service_v1.app.metadata[0].name
}

output "service_port" {
  description = "Service port"
  value       = kubernetes_service_v1.app.spec[0].port[0].port
}

