output "instances_public_ip" {
  description = "Informa os IPs públicos das instâncias"
  value = {
    for k, ip in oci_core_public_ip.public_ip_reserved : k => ip.ip_address
  }
}
