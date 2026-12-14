terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.6.0"
    }
  }
}

provider "docker" {}



module "app" {
  source   = "./modules"
  for_each = var.services

  name  = each.key
  image = each.value.image
  port  = each.value.port
}
