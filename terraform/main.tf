terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "3.9.0"
    }

    local = {
      source  = "hashicorp/local"
      version = "~> 2.6.1"
    }
  }

}
provider "random" {}

provider "local" {}

resource "random_pet" "my_pet" {
  length    = 2
  separator = "-"
}

resource "local_file" "pet" {
  filename = "${path.module}/pet.txt"
  content  = "My pet's name is ${random_pet.my_pet.id}"
}

output "pet_name" {
  description = "randomly generated pet name"
  value       = random_pet.my_pet.id
}
    