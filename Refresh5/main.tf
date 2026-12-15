terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.6.0"
    }
  }
}

provider "docker" {}

data "docker_registry_image" "ubuntu" {
  name = "ubuntu:latest"
}

output "digest" {
  value = data.docker_registry_image.ubuntu.sha256_digest

}