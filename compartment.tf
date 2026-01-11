resource "oci_identity_compartment" "development" {
  compartment_id = var.tenancy_id
  description    = var.compartment_description
  name           = var.compartment_name
}
