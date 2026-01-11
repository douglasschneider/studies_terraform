resource "oci_core_subnet" "vcn_private_subnet" {
  compartment_id = oci_identity_compartment.development.id
  vcn_id         = module.vcn.vcn_id
  cidr_block     = var.vcn_cidr_private_subnet

  route_table_id    = module.vcn.nat_route_id
  security_list_ids = [oci_core_security_list.private_security_list.id]
  display_name      = var.private_subnet_name
}
