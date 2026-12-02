variable "services" {
  type = map(number)
  default = {
    "web"   = 8081
    "api"   = 8082
    "admin" = 8083
  }

}
