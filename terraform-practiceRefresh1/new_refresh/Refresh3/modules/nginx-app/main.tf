terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.6.0"
    }
  }
}


resource "docker_image" "images" {
  name = "nginx:alpine"
}

resource "docker_container" "nginx" {
  name  = var.name
  image = docker_image.images.image_id

  ports {
    internal = 80
    external = var.port
  }
}

