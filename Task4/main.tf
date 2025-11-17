/**
 * @brief: облачная инфраструктура с помощью Terraform на примере nginx сервера
 */

terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "app_network" {
  name = "app-network"
}

resource "docker_volume" "data_disk" {
  name = var.data_volume_name
}

resource "docker_image" "app_image" {
  name = var.image_name
}

resource "docker_container" "app_server" {
  name  = var.container_name
  image = docker_image.app_image.image_id

  ports {
    internal = 80
    external = var.external_port
  }

  networks_advanced {
    name = docker_network.app_network.name
  }

  mounts {
    target = "/usr/share/nginx/html"
    source = docker_volume.data_disk.name
    type   = "volume"
  }
}
