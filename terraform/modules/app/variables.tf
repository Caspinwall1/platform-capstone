variable "name" {
  description = "Application name"
  type        = string
}

variable "namespace" {
  description = "Kubernetes namespace"
  type        = string
}

variable "image" {
  description = "Container image"
  type        = string
}

variable "replicas" {
  description = "Number of Deployment replicas"
  type        = number
  default     = 2
}

variable "container_port" {
  description = "Port the application listens on"
  type        = number
  default     = 8080
}

variable "service_port" {
  description = "Kubernetes Service port"
  type        = number
  default     = 80
}

variable "node_port" {
  description = "Kubernetes NodePort"
  type        = number
  default     = 30080
}