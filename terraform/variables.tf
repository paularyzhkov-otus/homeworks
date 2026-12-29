variable "yc_token" {
  description = "Токен Yandex Cloud"
  type        = string
  sensitive   = true # Отключаем вывод (echo) токена в консоль при выполнении terraform plan и terraform apply
}

variable "yc_cloud_id" {
  description = "ID облака в Yandex Cloud"
  type        = string
}

variable "yc_folder_id" {
  description = "ID каталога в Yandex Cloud"
  type        = string
}

variable "yc_zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-a"
}

variable "ssh_public_key_path" {
  description = "Путь к публичному SSH-ключу"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
  sensitive   = true # Отключаем вывод (echo) публичного ключа в консоль при выполнентт terraform plan и terraform apply
}
