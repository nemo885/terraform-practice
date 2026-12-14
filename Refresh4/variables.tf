variable "services" {
  type        = map(object({ image = string, port = number }))
  description = "services with image and port"
  default = {
    web = {
      image = "nginx:alpine"
      port  = 8080
    }
    whoami = {
      image = "traefik/whoami:latest"
      port  = 8090
    }
  }
}