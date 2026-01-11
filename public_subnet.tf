resource "oci_core_subnet" "vcn_public_subnet" {
  compartment_id = oci_identity_compartment.development.id
  vcn_id         = module.vcn.vcn_id
  cidr_block     = var.vcn_cidr_public_subnet

  route_table_id    = module.vcn.ig_route_id
  security_list_ids = [oci_core_security_list.public_security_list.id]
  display_name      = var.public_subnet_name
}
