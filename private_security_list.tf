resource "oci_core_security_list" "private_security_list" {
  compartment_id = oci_identity_compartment.development.id
  vcn_id         = module.vcn.vcn_id

  display_name = var.private_security_list_name

  egress_security_rules {
    stateless        = false
    destination      = var.all_ips
    destination_type = var.destination_type_block
    protocol         = "all"
  }

  # ICMP
  ingress_security_rules {
    stateless   = false
    source      = var.all_ips
    source_type = var.destination_type_block
    protocol    = "1"

    icmp_options {
      type = 3
      code = 4
    }
  }

  ingress_security_rules {
    stateless   = false
    source      = var.vcn_cidr_network
    source_type = var.destination_type_block
    protocol    = "1"

    icmp_options {
      type = 3
    }
  }

  # SSH
  ingress_security_rules {
    stateless   = false
    source      = var.vcn_cidr_network
    source_type = var.destination_type_block
    protocol    = "6"
    tcp_options {
      min = 22
      max = 22
    }
  }
}
