resource "oci_core_instance" "instances" {
  for_each = var.instances

  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
  compartment_id      = oci_identity_compartment.development.id
  display_name        = each.key

  shape = var.shape_arm_config_common.shape
  shape_config {
    ocpus         = each.value.ocpus
    memory_in_gbs = var.shape_arm_config_common.memory_in_gbs
  }

  # Imagem utilizada
  source_details {
    source_id   = data.oci_core_images.latest_oracle_linux.images[0].id
    source_type = "image"
  }

  create_vnic_details {
    subnet_id        = each.value.public_net ? oci_core_subnet.vcn_public_subnet.id : oci_core_subnet.vcn_private_subnet.id
    assign_public_ip = each.value.assign_public_ip
  }

  metadata = {
    ssh_authorized_keys = file(var.ssh_key_instances)
  }

  preserve_boot_volume = false
}

resource "oci_core_public_ip" "public_ip_reserved" {
  # Filtrar apenas se a instância precisa de IP público
  for_each = {
    for k, v in var.instances : k => v if v.need_public_ip
  }

  compartment_id = oci_identity_compartment.development.id
  display_name   = "ip_${each.key}"
  lifetime       = "RESERVED"

  private_ip_id = data.oci_core_private_ips.instance_private_ip[each.key].private_ips[0].id

  depends_on = [oci_core_instance.instances]
}
