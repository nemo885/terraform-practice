variable "sites" {
  type = map(number)
  default = {
    blog = 8201
    shop = 8202
    docs = 8203
  }

}