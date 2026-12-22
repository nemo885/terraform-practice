terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.6.0"
    }
  }
}

provider "docker" {}


variable "services" {
  type        = map(number)
  description = "service names and their external ports"
  default = {
    web   = 8081
    api   = 8082
    admin = 8083
  }
}



output "urls" {
  value = { for k, m in module.apps : k => m.url }
}


module "apps" {
  source   = "./modules/nginx-app"
  for_each = var.services

  name = "mod-${each.key}"
  port = each.value
}

resource "docker_image" "images" {
  name         = "nginx:alpine"
  keep_locally = true
}