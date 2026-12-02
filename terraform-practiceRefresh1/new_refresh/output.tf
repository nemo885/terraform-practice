output "urls" {
  value = { for svc, port in var.services : svc => "http://localhost:${port}" }
}