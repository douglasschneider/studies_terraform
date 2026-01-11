module "vcn" {
  source  = "oracle-terraform-modules/vcn/oci"
  version = "~> 3.6.0"

  compartment_id = oci_identity_compartment.development.id
  region         = var.region

  vcn_name                = var.vcn_name
  create_internet_gateway = true
  create_nat_gateway      = true
  create_service_gateway  = true

  vcn_dns_label = var.dns_label
  vcn_cidrs     = var.vcn_cidr
}
