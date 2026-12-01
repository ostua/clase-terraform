resource "proxmox_virtual_environment_vm" "vm1" {
  name        = "vm-ostua-1"
  description = "Managed by Terraform"
  tags        = ["terraform", "ubuntu"]

  pool_id = "ISI-terraform"
  node_name = "asterix"
  
  migrate   = true         # Fuerza la migración en caliente/frío en lugar de destruir la VM

# el VMID debe ser unico en el cluster.
# si lo dejo comentado coge el primero libre.
# vm_id     = 3502

  started = false         # No arranca la VM tras la creación
  stop_on_destroy = true  # Detiene la VM al destruirla

  cpu {
    cores = 1
  }

  memory {
    dedicated = 1024
    floating = 512
  }

  disk {
    datastore_id = "local-ssd"
    file_format = "raw"
    interface    = "scsi0"
    size = 4
  }

  cdrom {
    file_id = "nfs-coria:iso/ostua-ubuntu-24.04.4-live-server-amd64.iso"
    interface    = "ide0"
  }

  network_device {
    bridge = "vmbr0"
  }
}
