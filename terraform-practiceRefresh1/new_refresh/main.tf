terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.6.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "images" {
  name = "nginx:alpine"
}



locals {
  prefix = "refresh"
}

resource "docker_container" "app" {
  for_each = var.services
  name     = "${local.prefix}-${each.key}"

  image = docker_image.images.image_id
  ports {
    internal = 80
    external = each.value
  }

}


