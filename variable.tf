variable "resource_group_name" {
  description = "name of rs group"
  type        = string
  default     = "anilankem-rg"

}

variable "location" {
  description = "name of location"
  type        = string
  default     = "eastus"

}

variable "vnet_name" {
  description = "vnet name"
  type        = string
  default     = "vnet"

}

variable "vnet_address_space" {
  description = "vnet address space details"
  type        = list(string)
  default     = ["10.0.0.0/16"]

}

variable "subnet_name" {
  description = "name of subnet"
  type        = string
  default     = "subnet"

}

variable "subnet_address_prefix" {
  description = "this address prefix"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "env" {
  description = "name of env"
  type        = string
  default     = "dev"
}


variable "bussiness_unit" {
  type    = string
  default = "it"
}