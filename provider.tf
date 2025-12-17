terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.89"  # или просто ">= 0.60" для любой свежей
    }
  }
}

provider "proxmox" {
  endpoint = "https://localshost:8006/"  # Обратите внимание: endpoint, а не pm_api_url!
  username = "root@pam"              # Или лучше API token!
  password = var.password
  insecure = true                    # Только для теста (игнорирует самоподписанный SSL)
}