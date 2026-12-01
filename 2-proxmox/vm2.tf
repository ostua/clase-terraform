resource "proxmox_virtual_environment_vm" "vm2" {
  name        = "vm-ostua-2"
  description = "Managed by Terraform"
  tags        = ["terraform", "debian"]

  pool_id = "ISI-terraform"
  node_name = "asterix"
 
  migrate   = true         # Fuerza la migración en caliente/frío en lugar de destruir la VM

# el VMID debe ser unico en el cluster.
# si lo dejo comentado coge el primero libre.
# vm_id     = 3503

  started = false         # No arranca la VM tras la creación
  stop_on_destroy = true  # Detiene la VM al destruirla

  cpu {
    cores = 1
  }

  memory {
    dedicated = 1024
    floating = 1024
  }

  disk {
    datastore_id = "local-ssd"
    file_format = "raw"
    interface    = "scsi0"
    size = 2
  }

  cdrom {
    file_id = "nfs-coria:iso/ostua-debian-13.1.0-amd64-netinst.iso"
    interface    = "ide0"
  }

  network_device {
    bridge = "vmbr0"
  }
}
