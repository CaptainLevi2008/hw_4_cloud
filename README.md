# ДЗ-4: облака
- **ФИО**: Миних Альберт Александрович
- **Ожидаемые баллы:** 7 (6 + 1 бонус за Terraform на уровне 6)
## 4 балла — зарегистрироваться в облаке

![4.png](4/4.png)

## 6 баллов — создать ВМ и сеть(через консоль)

![6-net.png](6/6-net.png)
![6-subnet.png](6/6-subnet.png)
![6-vm1.png](6/6-vm1.png)
![6-vm2.png](6/6-vm2.png)
```
PS C:\Windows\system32> ssh captainlevi@51.250.75.242
The authenticity of host '51.250.75.242 (51.250.75.242)' can't be established.
ED25519 key fingerprint is SHA256:vYJ2bb956FBJtqpyJ7k1GEyOJX/Xfm6EaWGdj7DQn9Y.
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added '51.250.75.242' (ED25519) to the list of known hosts.
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-204-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Thu Dec 10 17:37:52 UTC 2026

  System load:  0.19              Processes:             100
  Usage of /:   20.5% of 9.04GB   Users logged in:       0
  Memory usage: 8%                IPv4 address for eth0: 10.10.1.34
  Swap usage:   0%


Expanded Security Maintenance for Applications is not enabled.

0 updates can be applied immediately.

Enable ESM Apps to receive additional future security updates.
See https://ubuntu.com/esm or run: sudo pro status


The list of available updates is more than a week old.
To check for new updates run: sudo apt update


The programs included with the Ubuntu system are free software;
the exact distribution terms for each program are described in the
individual files in /usr/share/doc/*/copyright.

Ubuntu comes with ABSOLUTELY NO WARRANTY, to the extent permitted by
applicable law.

captainlevi@hw4:~$ hostname
hw4
captainlevi@hw4:~$ ip -brief address
lo               UNKNOWN        127.0.0.1/8 ::1/128
eth0             UP             10.10.1.34/24 metric 100 fe80::d20d:1dff:fedf:45f3/64
```

- Диапазон подсети:`10.10.1.0/24`
- Внутренний IP ВМ:`10.10.1.34`
- Внешний IP:`51.250.75.242`

## 6 + 1 баллов — создать ВМ и сеть через Terraform
Перед созданием: в`main.tf` заменить:
- `cloud_id` и `folder_id` в блоке `provider`: свои id облака и папки;
- публичный SSH-ключ в `metadata.ssh-keys`: свой публичны ssh-ключ.

Создание:
```bash
$env:YC_TOKEN = yc iam create-token
terraform init
terraform apply
ssh ubuntu@<значение ex_ip>
```

Результаты:

```bash
PS C:\Users\Admin\PycharmProjects\hw_4_cloud\6> $env:YC_TOKEN = yc iam create-token

You are going to be authenticated via subject-id 'ajentn4p62vk27aljldv'.
Authentication web site will be opened.
After your successful authentication, you will be redirected to cloud console.

PS C:\Users\Admin\PycharmProjects\hw_4_cloud\6> terraform apply
data.yandex_compute_image.ubuntu: Reading...
data.yandex_compute_image.ubuntu: Read complete after 1s [id=fd80esghkdgllqnqvf9a]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the
following symbols:
  + create

Terraform will perform the following actions:

  # yandex_compute_instance.vm will be created
  + resource "yandex_compute_instance" "vm" {
      + created_at                = (known after apply)
      + folder_id                 = (known after apply)
      + fqdn                      = (known after apply)
      + gpu_cluster_id            = (known after apply)
      + hardware_generation       = (known after apply)
      + hostname                  = "hw4-vm"
      + id                        = (known after apply)
      + maintenance_grace_period  = (known after apply)
      + maintenance_policy        = (known after apply)
      + metadata                  = {
          + "ssh-keys" = "ubuntu:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFOD/DPLRbrZi1xRZUsC25zn/JF5C8ITlMBG7q7mrGMH admin@DESKTOP-UTLULQU"
        }
      + name                      = "hw4-vm"
      + network_acceleration_type = "standard"
      + platform_id               = "standard-v3"
      + reserved_instance_pool_id = (known after apply)
      + status                    = (known after apply)
      + zone                      = (known after apply)

      + boot_disk {
          + auto_delete = true
          + device_name = (known after apply)
          + disk_id     = (known after apply)
          + mode        = (known after apply)

          + initialize_params {
              + block_size  = (known after apply)
              + description = (known after apply)
              + image_id    = "fd80esghkdgllqnqvf9a"
              + name        = (known after apply)
              + size        = 10
              + snapshot_id = (known after apply)
              + type        = "network-hdd"
            }
        }

      + metadata_options (known after apply)

      + network_interface {
          + index              = (known after apply)
          + ip_address         = (known after apply)
          + ipv4               = true
          + ipv6               = (known after apply)
          + ipv6_address       = (known after apply)
          + mac_address        = (known after apply)
          + nat                = true
          + nat_ip_address     = (known after apply)
          + nat_ip_version     = (known after apply)
          + security_group_ids = (known after apply)
          + subnet_id          = (known after apply)
        }

      + placement_policy (known after apply)

      + resources {
          + core_fraction = 20
          + cores         = 2
          + memory        = 2
        }

      + scheduling_policy (known after apply)
    }

  # yandex_vpc_network.net will be created
  + resource "yandex_vpc_network" "net" {
      + created_at                = (known after apply)
      + default_security_group_id = (known after apply)
      + folder_id                 = (known after apply)
      + id                        = (known after apply)
      + labels                    = (known after apply)
      + name                      = "hw4"
      + subnet_ids                = (known after apply)
    }

  # yandex_vpc_security_group.sg will be created
  + resource "yandex_vpc_security_group" "sg" {
      + created_at = (known after apply)
      + folder_id  = (known after apply)
      + id         = (known after apply)
      + labels     = (known after apply)
      + name       = "hw4-vm-sg"
      + network_id = (known after apply)
      + status     = (known after apply)

      + egress {
          + from_port         = -1
          + id                = (known after apply)
          + labels            = (known after apply)
          + port              = -1
          + protocol          = "ANY"
          + to_port           = -1
          + v4_cidr_blocks    = [
              + "0.0.0.0/0",
            ]
          + v6_cidr_blocks    = []
            # (3 unchanged attributes hidden)
        }

      + ingress {
          + from_port         = -1
          + id                = (known after apply)
          + labels            = (known after apply)
          + port              = 22
          + protocol          = "TCP"
          + to_port           = -1
          + v4_cidr_blocks    = [
              + "0.0.0.0/0",
            ]
          + v6_cidr_blocks    = []
            # (3 unchanged attributes hidden)
        }
    }

  # yandex_vpc_subnet.subnet will be created
  + resource "yandex_vpc_subnet" "subnet" {
      + created_at     = (known after apply)
      + folder_id      = (known after apply)
      + id             = (known after apply)
      + labels         = (known after apply)
      + name           = "hw4-subnet"
      + network_id     = (known after apply)
      + v4_cidr_blocks = [
          + "10.10.1.0/24",
        ]
      + v6_cidr_blocks = (known after apply)
      + zone           = "ru-central1-a"
    }

Plan: 4 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + ex_ip = (known after apply)

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

yandex_vpc_network.net: Creating...
yandex_vpc_network.net: Creation complete after 3s [id=enp5gk79d221tj1sp60j]
yandex_vpc_subnet.subnet: Creating...
yandex_vpc_security_group.sg: Creating...
yandex_vpc_subnet.subnet: Creation complete after 1s [id=e9bo4dsk2vltlqocgg78]
yandex_vpc_security_group.sg: Creation complete after 4s [id=enpb3l4unc8t9giifugo]
yandex_compute_instance.vm: Creating...
yandex_compute_instance.vm: Still creating... [00m10s elapsed]
yandex_compute_instance.vm: Still creating... [00m20s elapsed]
yandex_compute_instance.vm: Still creating... [00m30s elapsed]
yandex_compute_instance.vm: Still creating... [00m40s elapsed]
yandex_compute_instance.vm: Creation complete after 42s [id=fhmjj0pdn5tht5fa3b1h]

Apply complete! Resources: 4 added, 0 changed, 0 destroyed.

Outputs:

ex_ip = "89.169.145.181"
PS C:\Users\Admin\PycharmProjects\hw_4_cloud\6> ssh ubuntu@89.169.145.181
The authenticity of host '89.169.145.181 (89.169.145.181)' can't be established.
ED25519 key fingerprint is SHA256:a4Q8NpPv4NYGmRHgkZ0VIpUejvaNY8v6mapvypLfJjk.
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added '89.169.145.181' (ED25519) to the list of known hosts.
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-204-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Sun Dec 13 15:52:11 UTC 2026

  System load:  0.0               Processes:             92
  Usage of /:   20.3% of 9.04GB   Users logged in:       0
  Memory usage: 8%                IPv4 address for eth0: 10.10.1.32
  Swap usage:   0%


Expanded Security Maintenance for Applications is not enabled.

0 updates can be applied immediately.

Enable ESM Apps to receive additional future security updates.
See https://ubuntu.com/esm or run: sudo pro status


The list of available updates is more than a week old.
To check for new updates run: sudo apt update


The programs included with the Ubuntu system are free software;
the exact distribution terms for each program are described in the
individual files in /usr/share/doc/*/copyright.

Ubuntu comes with ABSOLUTELY NO WARRANTY, to the extent permitted by
applicable law.

To run a command as administrator (user "root"), use "sudo <command>".
See "man sudo_root" for details.

ubuntu@hw4-vm:~$ hostname
hw4-vm
ubuntu@hw4-vm:~$ ip -brief address
lo               UNKNOWN        127.0.0.1/8 ::1/128
eth0             UP             10.10.1.32/24 metric 100 fe80::d20d:13ff:fe98:32db/64
```
![img.png](6/6+1-net.png)
![img.png](6/6+1-subnet.png)
![img.png](6/6+1-vm1.png)
![img.png](6/6+1-vm2.png)
- Диапазон подсети:`10.10.1.0/24`
- Внутренний IP ВМ:`10.10.1.32`
- Внешний IP:`89.169.145.181`

Уничтожение:
```bash
PS C:\Users\Admin\PycharmProjects\hw_4_cloud\6> terraform destroy
data.yandex_compute_image.ubuntu: Reading...
yandex_vpc_network.net: Refreshing state... [id=enp5gk79d221tj1sp60j]
data.yandex_compute_image.ubuntu: Read complete after 0s [id=fd80esghkdgllqnqvf9a]
yandex_vpc_subnet.subnet: Refreshing state... [id=e9bo4dsk2vltlqocgg78]
yandex_vpc_security_group.sg: Refreshing state... [id=enpb3l4unc8t9giifugo]
yandex_compute_instance.vm: Refreshing state... [id=fhmjj0pdn5tht5fa3b1h]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the
following symbols:
  - destroy

Terraform will perform the following actions:

  # yandex_compute_instance.vm will be destroyed
  - resource "yandex_compute_instance" "vm" {
      - created_at                = "2026-12-13T15:41:01Z" -> null
      - folder_id                 = "b1g3do3n9vgu20bgtvbu" -> null
      - fqdn                      = "hw4-vm.ru-central1.internal" -> null
      - hardware_generation       = [
          - {
              - generation2_features = []
              - legacy_features      = [
                  - {
                      - pci_topology = "PCI_TOPOLOGY_V2"
                    },
                ]
            },
        ] -> null
      - hostname                  = "hw4-vm" -> null
      - id                        = "fhmjj0pdn5tht5fa3b1h" -> null
      - labels                    = {} -> null
      - metadata                  = {
          - "ssh-keys" = "ubuntu:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFOD/DPLRbrZi1xRZUsC25zn/JF5C8ITlMBG7q7mrGMH admin@DESKTOP-UTLULQU"
        } -> null
      - name                      = "hw4-vm" -> null
      - network_acceleration_type = "standard" -> null
      - platform_id               = "standard-v3" -> null
      - status                    = "running" -> null
      - zone                      = "ru-central1-a" -> null
        # (5 unchanged attributes hidden)

      - boot_disk {
          - auto_delete = true -> null
          - device_name = "fhmu89j1c2b5c434a15o" -> null
          - disk_id     = "fhmu89j1c2b5c434a15o" -> null
          - mode        = "READ_WRITE" -> null

          - initialize_params {
              - block_size  = 4096 -> null
              - image_id    = "fd80esghkdgllqnqvf9a" -> null
                name        = null
              - size        = 10 -> null
              - type        = "network-hdd" -> null
                # (3 unchanged attributes hidden)
            }
        }

      - metadata_options {
          - aws_v1_http_endpoint = 1 -> null
          - aws_v1_http_token    = 2 -> null
          - aws_v2_http_endpoint = 1 -> null
          - aws_v2_http_token    = 1 -> null
          - gce_http_endpoint    = 1 -> null
          - gce_http_token       = 1 -> null
        }

      - network_interface {
          - index              = 0 -> null
          - ip_address         = "10.10.1.32" -> null
          - ipv4               = true -> null
          - ipv6               = false -> null
          - mac_address        = "d0:0d:13:98:32:db" -> null
          - nat                = true -> null
          - nat_ip_address     = "89.169.145.181" -> null
          - nat_ip_version     = "IPV4" -> null
          - security_group_ids = [
              - "enpb3l4unc8t9giifugo",
            ] -> null
          - subnet_id          = "e9bo4dsk2vltlqocgg78" -> null
            # (1 unchanged attribute hidden)
        }

      - placement_policy {
          - host_affinity_rules       = [] -> null
          - placement_group_partition = 0 -> null
            # (1 unchanged attribute hidden)
        }

      - resources {
          - core_fraction = 20 -> null
          - cores         = 2 -> null
          - gpus          = 0 -> null
          - memory        = 2 -> null
        }

      - scheduling_policy {
          - preemptible = false -> null
        }
    }

  # yandex_vpc_network.net will be destroyed
  - resource "yandex_vpc_network" "net" {
      - created_at                = "2026-12-13T15:40:54Z" -> null
      - default_security_group_id = "enpbf7r572i8orhlc82d" -> null
      - folder_id                 = "b1g3do3n9vgu20bgtvbu" -> null
      - id                        = "enp5gk79d221tj1sp60j" -> null
      - labels                    = {} -> null
      - name                      = "hw4" -> null
      - subnet_ids                = [
          - "e9bo4dsk2vltlqocgg78",
        ] -> null
        # (1 unchanged attribute hidden)
    }

  # yandex_vpc_security_group.sg will be destroyed
  - resource "yandex_vpc_security_group" "sg" {
      - created_at  = "2026-12-13T15:41:00Z" -> null
      - folder_id   = "b1g3do3n9vgu20bgtvbu" -> null
      - id          = "enpb3l4unc8t9giifugo" -> null
      - labels      = {} -> null
      - name        = "hw4-vm-sg" -> null
      - network_id  = "enp5gk79d221tj1sp60j" -> null
      - status      = "ACTIVE" -> null
        # (1 unchanged attribute hidden)

      - egress {
          - from_port         = -1 -> null
          - id                = "enpth61o3n7m32kbum4u" -> null
          - labels            = {} -> null
          - port              = -1 -> null
          - protocol          = "ANY" -> null
          - to_port           = -1 -> null
          - v4_cidr_blocks    = [
              - "0.0.0.0/0",
            ] -> null
          - v6_cidr_blocks    = [] -> null
            # (3 unchanged attributes hidden)
        }

      - ingress {
          - from_port         = -1 -> null
          - id                = "enpqde2ifke1q7l5n9co" -> null
          - labels            = {} -> null
          - port              = 22 -> null
          - protocol          = "TCP" -> null
          - to_port           = -1 -> null
          - v4_cidr_blocks    = [
              - "0.0.0.0/0",
            ] -> null
          - v6_cidr_blocks    = [] -> null
            # (3 unchanged attributes hidden)
        }
    }

  # yandex_vpc_subnet.subnet will be destroyed
  - resource "yandex_vpc_subnet" "subnet" {
      - created_at     = "2026-12-13T15:40:57Z" -> null
      - folder_id      = "b1g3do3n9vgu20bgtvbu" -> null
      - id             = "e9bo4dsk2vltlqocgg78" -> null
      - labels         = {} -> null
      - name           = "hw4-subnet" -> null
      - network_id     = "enp5gk79d221tj1sp60j" -> null
      - v4_cidr_blocks = [
          - "10.10.1.0/24",
        ] -> null
      - v6_cidr_blocks = [] -> null
      - zone           = "ru-central1-a" -> null
        # (2 unchanged attributes hidden)
    }

Plan: 0 to add, 0 to change, 4 to destroy.

Changes to Outputs:
  - ex_ip = "89.169.145.181" -> null

Do you really want to destroy all resources?
  Terraform will destroy all your managed infrastructure, as shown above.
  There is no undo. Only 'yes' will be accepted to confirm.

  Enter a value: yes

yandex_compute_instance.vm: Destroying... [id=fhmjj0pdn5tht5fa3b1h]
yandex_compute_instance.vm: Still destroying... [id=fhmjj0pdn5tht5fa3b1h, 00m10s elapsed]
yandex_compute_instance.vm: Still destroying... [id=fhmjj0pdn5tht5fa3b1h, 00m20s elapsed]
yandex_compute_instance.vm: Destruction complete after 26s
yandex_vpc_subnet.subnet: Destroying... [id=e9bo4dsk2vltlqocgg78]
yandex_vpc_security_group.sg: Destroying... [id=enpb3l4unc8t9giifugo]
yandex_vpc_security_group.sg: Destruction complete after 1s
yandex_vpc_subnet.subnet: Destruction complete after 5s
yandex_vpc_network.net: Destroying... [id=enp5gk79d221tj1sp60j]
yandex_vpc_network.net: Destruction complete after 0s

Destroy complete! Resources: 4 destroyed.
```

## 8 баллов — ВМ за балансировщиком

1. Разверните минимум две ВМ с простым HTTP-сервисом. Можно использовать Nginx или небольшой сервер на любом языке. Пример будет доступен по ссылке ниже
2. Ответ каждой ВМ должен содержать её имя или другой уникальный идентификатор. Например: `Hello from vm-1` и `Hello from vm-2`
3. Создайте внешний балансировщик и подключите к нему обе ВМ
4. Настройте проверки работоспособности — health checks
5. Обеспечьте доступ к приложению только через балансировщик

**Проверить и показать:**

1. Несколько запросов на адрес балансировщика дают ответы от обеих ВМ
2. После остановки сервиса на одной ВМ и срабатывания health checks новые запросы обслуживаются оставшейся ВМ.
3. Прямой доступ к приложению в обход балансировщика закрыт: покажите отсутствие публичных IP, сетевые правила и неуспешную попытку подключения к прикладному порту из другой ВМ сети, которой такой доступ не разрешён

**Сдать:** схему инфраструктуры, настройки доступа и подтверждения трёх проверок. После записи доказательств ресурсы можно удалить

**Критерий:** один сервер за балансировщиком, балансировщик без health checks или открытый прямой доступ к приложению не закрывают уровень на 8.