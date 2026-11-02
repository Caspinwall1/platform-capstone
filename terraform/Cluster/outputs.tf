
output "endpoint" {
  description = "Kubernetes API server endpoint"
  value       = kind_cluster.cluster.endpoint
}

output "kubeconfig_path" {
  description = "Path to the cluster kubeconfig file"
  value       = kind_cluster.cluster.kubeconfig_path
}
