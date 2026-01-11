variable "api_fingerprint" {
  description = "Fingerprint da chave privada da OCI API"
  type        = string
  sensitive   = true
}

variable "api_private_key_path" {
  description = "Caminho da chave privada para a OCI API"
  type        = string
  sensitive   = true
}

variable "tenancy_id" {
  description = "Tenancy ID para os recursos"
  type        = string
  sensitive   = true
}

variable "user_id" {
  description = "User ID para os recursos para o Terraform"
  type        = string
  sensitive   = true
}

variable "region" {
  description = "Região para o projeto na OCI"
  type        = string
}

variable "api_private_key_password" {
  description = "Senha da chave da OCI API"
  type        = string
  sensitive   = true
  default     = ""
}

variable "compartment_name" {
  description = "Nome do compartimento utilizado"
  type        = string
}

variable "compartment_description" {
  description = "Descrição do compartimento utilizado"
  type        = string
}

variable "vcn_name" {
  description = "Nome da VCN do projeto"
  type        = string
}

variable "dns_label" {
  description = "Nome DNS da VCN"
  type        = string
}

variable "vcn_cidr" {
  description = "Range de IP utilizado na rede"
  type        = list(string)
  default     = ["172.16.0.0/16"]
}

variable "vcn_cidr_network" {
  description = "Rede utilizada no projeto"
  type        = string
  default     = "172.16.0.0/16"
}

variable "vcn_cidr_private_subnet" {
  description = "Range de IP da subnet privada"
  type        = string
  default     = "172.16.1.0/24"
}

variable "vcn_cidr_public_subnet" {
  description = "Range de IP da subnet pública"
  type        = string
  default     = "172.16.0.0/24"
}

variable "private_security_list_name" {
  description = "Nome da lista de segurança privada"
  type        = string
  default     = "security_list_private_subnet"
}

variable "public_security_list_name" {
  description = "Nome da lista de segurança pública"
  type        = string
  default     = "security_list_public_subnet"
}

variable "all_ips" {
  description = "Todos os IPs do IPv4"
  type        = string
  default     = "0.0.0.0/0"
}

variable "destination_type_block" {
  description = "Tipo do tipo de bloco"
  type        = string
  default     = "CIDR_BLOCK"
}

variable "private_subnet_name" {
  description = "Nome da subnet privada"
  type        = string
  default     = "private_subnet"
}

variable "public_subnet_name" {
  description = "Nome da subnet pública"
  type        = string
  default     = "public_subnet"
}

variable "shape_arm_config_common" {
  description = "Shape ARM utilizado no projeto"
  type = object({
    shape         = string
    memory_in_gbs = number
  })
  default = {
    shape         = "VM.Standard.A1.Flex"
    memory_in_gbs = 4
  }
}

variable "instances" {
  description = "Instâncias do projeto que serão utilizadas"
  type = map(object({
    ocpus            = number
    public_net       = bool
    assign_public_ip = bool
    need_public_ip   = bool
  }))

  default = {
    "load_balancer" = {
      ocpus            = 2
      public_net       = true
      assign_public_ip = false
      need_public_ip   = true
    },
    "app_01" = {
      ocpus            = 1
      public_net       = false
      assign_public_ip = false
      need_public_ip   = false
    },
    "app_02" = {
      ocpus            = 1
      public_net       = false
      assign_public_ip = false
      need_public_ip   = false
    }
  }
}

variable "image_shape_oracle" {
  description = "Sistema Operacional utilizado"
  type = object({
    shape        = string
    os_name      = string
    os_version   = number
    architecture = string
  })
  default = {
    shape        = "VM.Standard.A1.Flex"
    os_name      = "Oracle Linux"
    os_version   = 10
    architecture = "aarch64"
  }
}

variable "ssh_key_instances" {
  description = "Chave do SSH utilizada nas instâncias"
  type        = string
}
