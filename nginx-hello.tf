terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

provider "docker" {
  host = "unix:///home/alex/.docker/desktop/docker.sock"
}

resource "docker_image" "nginx-resource" {
  name = "nginxdemos/hello"
}

resource "docker_container" "nginx-container" {
  name  = "nginx-container"
  image = docker_image.nginx-resource.name
  ports {
    internal = 80
    external = 8001
  }
}
resource "docker_network" "private_network" {
  name = "alex-network"
}