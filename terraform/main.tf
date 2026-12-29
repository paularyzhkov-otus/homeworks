# Получаем образ Ubuntu 22.04 LTS
data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

# Создаём облачную сеть и подсеть
resource "yandex_vpc_network" "default" {
  name = "homework-network"
}

resource "yandex_vpc_subnet" "default" {
  name           = "homework-subnet"
  zone           = var.yc_zone
  network_id     = yandex_vpc_network.default.id
  v4_cidr_blocks = ["192.168.10.0/24"]
}

# Создаём виртуальную машину
resource "yandex_compute_instance" "vm" {
  name        = "otus-homework-vm"
  platform_id = "standard-v3"
  zone        = var.yc_zone

  resources {
    cores         = 2
    memory        = 2
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 10
      type     = "network-hdd"
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.default.id
    nat       = true # Выделяем публичный IPv4-адрес для доступа по SSH
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_public_key_path)}"
  }
}
