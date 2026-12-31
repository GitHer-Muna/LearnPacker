source "azure-arm" "ubuntu" {
  use_azure_cli_auth = true

  # Use the existing resource group for temporary build resources.
  build_resource_group_name = var.resource_group_name

  # Save the final Managed Image in the same resource group.
  managed_image_resource_group_name = var.resource_group_name
  managed_image_name                = var.image_name

  vm_size = var.vm_size

  os_type = "Linux"

  image_publisher = "Canonical"
  image_offer     = "ubuntu-24_04-lts"
  image_sku       = "server"
  image_version   = "latest"

  ssh_username = var.ssh_username

  azure_tags = {
    environment = "learning"
    project     = "LearnPacker"
    component   = "packer-image-build"
    managed_by  = "packer"
  }
}
