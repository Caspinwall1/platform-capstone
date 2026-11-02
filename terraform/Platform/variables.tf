# Optional but good practice: make replica count configurable
variable "replica_count" {
  description = "Number of capstone-api replicas"
  type        = number
  default     = 2
}

# Container port your API actually listens on (check Dockerfile/README!)
variable "container_port" {
  description = "Port the API process listens on inside the container"
  type        = number
  default     = 30080
}