terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.6.0"
    }
  }
}


resource "docker_image" "image" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "name" {
  image = docker_image.image.image_id
  name  = "svc-${var.name}"

  ports {
    internal = 80
    external = var.port
  }
}

variable "name" {
  type = string
}

variable "image" {
  type = string
}

variable "port" {
  type = number
}

output "url" {
  value = "http://localhost:${var.port}"
}