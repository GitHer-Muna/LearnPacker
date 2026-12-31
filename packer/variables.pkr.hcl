variable "resource_group_name" {
  type    = string
  default = "rg-packer-build"
}

variable "image_name" {
  type    = string
  default = "learnpacker-ubuntu2404-ansible-001"
}

variable "vm_size" {
  type    = string
  default = "Standard_B1ms"
}

variable "ssh_username" {
  type    = string
  default = "packer"
}

variable "website_title" {
  type        = string
  description = "Title displayed on the Nginx welcome page."
  default     = "My Packer Golden Image"
}

variable "website_message" {
  type        = string
  description = "Welcome message displayed on the Nginx welcome page."
  default     = "This website is running from an Azure VM created using a Packer-built Ubuntu image."
}