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
  description = ""
  default = {
    "web"   = 9091
    "api"   = 8082
    "admin" = 8083
  }

}

module "app" {
  source   = "./modules/nginx-app"
  for_each = var.services
  name     = each.key
  port     = each.value
}

output "urls" {
  value = { for k, m in module.app : k => m.url }
}