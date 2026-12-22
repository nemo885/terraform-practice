variable "host_port" {
  type        = number
  description = "default"
  default     = 8080

  validation {
    condition     = var.host_port >= 1024 && var.host_port <= 65535
    error_message = "Порт должен быть в диапазоне от 1024 до 65535."
  }
}

