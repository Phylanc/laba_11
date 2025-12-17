
resource "proxmox_vm_qemu" "gitlab"{
  vmid             = 180                    # уникальный ID VM
  name             = "okey"               # имя VM в Proxmox
  target_node      = "server1"              # имя ноды Proxmox
  agent            = 1                      # включить QEMU guest agent
  cores            = 2                      # количество ядер
  memory           = 8192                   # RAM в MB
  boot             = "order=scsi0"          # порядок загрузки
  clone            = "Ubuntu-24.04"         # имя вашего cloud-init template
  full_clone       = true                   # полный клон (не linked)
  scsihw           = "virtio-scsi-single"   # контроллер диска
  vm_state         = "running"              # запустить после создания
  automatic_reboot = true                   # авторебут при изменениях

  # Cloud-Init настройки (применяются после первого запуска)
  cicustom     = "vendor=local:snippets/qemu-guest-agent.yml"  # если используете custom snippet
  ciupgrade    = true
  nameserver   = ""                         # или укажите DNS
  ipconfig0    = "ip=192.168.0.180/24,gw=192.168.0.1"  # статический IP
  skip_ipv6    = true
  ciuser       = "alex"                     # пользователь в VM
  cipassword   = "1"                        # пароль (лучше не хардкодить!)
  sshkeys      = var.ssh_key                # SSH-ключ

  # Защита от случайного удаления (раскомментируйте)
  # lifecycle {
  #   prevent_destroy = true
  # }

  serial {
    id = 0
  }

  disks {
    scsi {
      scsi0 {
        disk {
          storage = "local-lvm"             # хранилище диска
          size    = "32G"
        }
      }
    }
    ide {
      ide2 {
        cloudinit {
          storage = "local-lvm"
        }
      }
    }
  }

  network {
    id     = 0
    bridge = "vmbr0"                        # сетевой бридж
    model  = "virtio"
  }
}