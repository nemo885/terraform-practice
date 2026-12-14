output "urls" {
  value = {
    for k, m in module.app : k => m.url
  }
}