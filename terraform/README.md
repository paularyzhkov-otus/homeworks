# Домашнее задание: Базовый Terraform-скрипт

## Описание проекта
Конфигурация Terraform предназначена для автоматического развёртывания виртуальной машины под управлением Ubuntu 22.04 LTS в облаке Yandex Cloud с настройкой облачной сети, подсети и доступом по SSH.

## Структура файлов
* `versions.tf` - объявление провайдера yandex-cloud/yandex и его параметров подключения.
* `variables.tf` - входные переменные (учётные данные, зона доступности, путь к SSH-ключу).
* `main.tf` - описание ресурсов: облачная сеть (yandex_vpc_network), подсеть (yandex_vpc_subnet) и виртуальная машина (yandex_compute_instance).
* `outputs.tf` - вывод внешнего и внутреннего IP-адресов созданной ВМ.
* `terraform.tfvars` - значения переменных (исключён из репозитория через `.gitignore`).

## Инструкция по воспроизведению

### 1. Предварительные требования
* Установленный Terraform версии >= 1.3.0. ![(скриншот)](screenshots/env_prepare/01_install_terraform.png)
* Аккаунт Yandex Cloud 
* Установленный YC CLI ![(скриншот)](screenshots/env_prepare/02_install_yc_cli.png), ![(скриншот)](screenshots/env_prepare/03_check_yc_cli.png)
* Произведена инициализация облака (команда: `yc init`), создан каталог (`folder_id`), облако (`cloud_id`), OAuth/IAM-токен ![(скриншот)](screenshots/env_prepare/04_init_yc.png)
* Сгенерированная пара SSH-ключей (`~/.ssh/id_ed25519.pub`).

### 2. Настройка переменных
Создать файл terraform.tfvars в директории с конфигурацией и заполнить его своими данными:
* `yc_token            = "<токен>"` # Получаем командой yc iam create-token на локальной машине
* `yc_cloud_id         = "<cloud_id>"` # Узнаем командой yc config list на локальной машине
* `yc_folder_id        = "<folder_id>"` # Узнаем командой yc config list на локальной машине
* `yc_zone             = "ru-central1-a"` # Определяем зону доступности (по умолчанию ru-central1-a)
* `ssh_public_key_path = "~/.ssh/id_ed25519.pub"`


### 3. Запуск и проверка
1. Инициализировать рабочую директорию:
   * команда:
   `terraform init`
   ![(cкриншот)](screenshots/terraform_exec/01_terraform_init.png)
   
2. Проверить план создаваемых ресурсов:
   * команда:
   `terraform plan`
   ![(cкриншот)](screenshots/terraform_exec/02_terraform_plan.png)

3. Применить конфигурацию:
   * команда:
   `terraform apply`
   ![(cкриншот)](screenshots/terraform_exec/03_terraform_apply.png)

4. После завершения работы Terraform выведет IP-адрес в секции Output. Проверить доступность ВМ по SSH:
   * команда:
   `ssh ubuntu@<external_ip_address_vm>`
   ![(cкриншот)](screenshots/terraform_exec/04_ssh_connect.png)

5. Для удаления созданной инфраструктуры выполнить:
   * команда:
   `terraform destroy`
   
