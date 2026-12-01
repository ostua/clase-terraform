# incluimos el proveedor de Proxmox en terraform
terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.124.0"
    }
  }
}

# configuramos el proveedor
provider "proxmox" {
  # completa estas 3 lineas:
  endpoint = "https://asterix.dte.us.es:8006/"
  username = "MIUSUARIO@pve"
  password = "MICLAVE"

  random_vm_ids      = true # Opcional: asigna un vm_id random
  random_vm_id_start = 3500 # Opcional: inicio del rango
  random_vm_id_end   = 3599 # Opcional: fin del rango

}
