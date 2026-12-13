terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

provider "yandex" {
  cloud_id  = "b1g155r27qq2cs0ha3tk"
  folder_id = "b1g3do3n9vgu20bgtvbu"
  zone      = "ru-central1-a"
}

resource "yandex_vpc_network" "net" {
  name = "hw4"
}

resource "yandex_vpc_subnet" "subnet" {
  name           = "hw4-subnet"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.net.id
  v4_cidr_blocks = ["10.10.1.0/24"]
}

resource "yandex_vpc_security_group" "sg" {
  name       = "hw4-vm-sg"
  network_id = yandex_vpc_network.net.id
  ingress {
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

resource "yandex_compute_instance" "vm" {
  name        = "hw4-vm"
  hostname    = "hw4-vm"
  platform_id = "standard-v3"
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }
  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 10
    }
  }
  network_interface {
    subnet_id          = yandex_vpc_subnet.subnet.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.sg.id]
  }
  metadata = {
    ssh-keys = "ubuntu:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFOD/DPLRbrZi1xRZUsC25zn/JF5C8ITlMBG7q7mrGMH admin@DESKTOP-UTLULQU"
  }
}

output "ex_ip" {
  value = yandex_compute_instance.vm.network_interface[0].nat_ip_address
}