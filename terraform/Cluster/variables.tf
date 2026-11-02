
variable "cluster_name" {
  description = "Name of the local Kind cluster"
  type        = string
  default     = "capstone"
}

variable "worker_count" {
  description = "Number of worker nodes (1 to 3)"
  type        = number
  default     = 2

  validation {
    condition     = var.worker_count >= 1 && var.worker_count <= 3 && floor(var.worker_count) == var.worker_count
    error_message = "worker_count must be a whole number between 1 and 3."
  }
}

variable "node_image" {
  description = "Container image used for Kind Kubernetes nodes"
  type        = string
  default     = "kindest/node:v1.31.0"
}
