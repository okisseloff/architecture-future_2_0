variable "container_name" {
  description = "Основной контейнер"
  type        = string
  default     = "app-server-container"
}

variable "image_name" {
  description = "Docker-образ"
  type        = string
  default     = "nginx:latest"
}

variable "data_volume_name" {
  description = "Docker-том"
  type        = string
  default     = "app-data-volume"
}

variable "external_port" {
  description = "Внешний порт"
  type        = number
  default     = 8080
}
