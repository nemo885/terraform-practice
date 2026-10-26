terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

data "local_file" "from_module_1" {
  filename = "${path.module}/../hello.txt"
}

resource "docker_network" "app_net" {
    name   = "example_network"
    internal = false

   ipam_config {
    subnet  = cidrsubnet(local.base_cidr, 8, 1)    
  }
}


resource "docker_network" "db_net" {
  name = "example2_network"
  ipam_config {
    subnet = cidrsubnet(local.base_cidr, 8, 2)
  }
}


resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = true
}


resource "docker_container" "web" {
  name  = "web_server"
  image = docker_image.nginx.image_id
  
  networks_advanced {
    name = docker_network.app_net.name
  }
}

locals {
  base_cidr   = "10.20.0.0/16"
}