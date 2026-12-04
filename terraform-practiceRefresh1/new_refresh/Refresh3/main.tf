terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.6.0"
    }
  }
}

provider "docker" {}

module "web" {
  source = "./modules/nginx-app"
  name   = "mod-web"
  port   = 8081

}

output "web-url" {
  value = module.web.url

}

module "api" {
  source = "./modules/nginx-app"
  name   = "mod-api"
  port   = 8082

}

output "api-url" {
  value = module.api.url

}