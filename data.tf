data "oci_identity_availability_domains" "ads" {
  compartment_id = oci_identity_compartment.development.id
}

data "oci_core_vnic_attachments" "instances_vnics" {
  for_each       = var.instances
  compartment_id = oci_identity_compartment.development.id
  instance_id    = oci_core_instance.instances[each.key].id
}

data "oci_core_private_ips" "instance_private_ip" {
  for_each = var.instances
  vnic_id  = data.oci_core_vnic_attachments.instances_vnics[each.key].vnic_attachments[0].vnic_id
}
