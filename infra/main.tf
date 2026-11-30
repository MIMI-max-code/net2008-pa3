terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

#Tells terraform how to talk and communicate with docker
provider "docker" {}

resource "docker_network" "pa3_net" {
  name = "pa3-net"
}

resource "docker_volume" "pa3_out" {
  name = "pa3-out"
}

resource "docker_container" "app" {
  name    = "pa3-app"
  image   = "net2008-pa3:1.0"
  command = ["/data/access.log", "/out"]
  #this is used in order to make it run only once not continuously which is what it does at default and then exits
  must_run = false

  networks_advanced {
    name = docker_network.pa3_net.name
  }

  volumes {
    host_path      = abspath("${path.module}/../data")
    container_path = "/data"
    read_only      = true
  }

  volumes {
    volume_name    = docker_volume.pa3_out.name
    container_path = "/out"
  }

  labels {
    label = "owner"
    value = var.student_id_last4
  }

}


resource "docker_container" "report" {
  name    = "pa3-report"
  image   = "debian:bookworm-slim"
  command = ["sleep", "infinity"]

  networks_advanced {
    name = docker_network.pa3_net.name
  }

  volumes {
    volume_name    = docker_volume.pa3_out.name
    container_path = "/out"
  }

  ports {
    internal = 80
    external = var.report_port
  }

  labels {
    label = "owner"
    value = var.student_id_last4
  }

}
