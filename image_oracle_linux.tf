data "oci_core_images" "latest_oracle_linux" {
  compartment_id           = oci_identity_compartment.development.id
  operating_system         = var.image_shape_oracle.os_name
  operating_system_version = var.image_shape_oracle.os_version
  shape                    = var.image_shape_oracle.shape

  # Verifica se a imagem é oficial e ativa
  state = "AVAILABLE"

  filter {
    name   = "display_name"
    values = ["^.*${var.image_shape_oracle.architecture}-.*$"]
    regex  = true
  }
}
