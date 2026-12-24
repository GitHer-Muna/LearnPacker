variable "resource_group_name" {
  type    = string
  default = "rg-packer-build"
}

variable "image_name" {
  type    = string
  default = "packer-ubuntu-nginx-001"
}

variable "vm_size" {
  type    = string
  default = "Standard_B1ms"
}

variable "ssh_username" {
  type    = string
  default = "packer"
}