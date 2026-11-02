terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "3.4.0"
    }
  }
  backend "kubernetes" {
    secret_suffix  = "platform"
    config_path    = "~/.kube/config"
    config_context = "kind-capstone"
    namespace      = "default"
  }
}



provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "kind-capstone"
}


