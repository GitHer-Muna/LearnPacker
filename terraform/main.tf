# Reference the existing shared resource group.
data "azurerm_resource_group" "existing" {
  name = var.resource_group_name
}

# Dedicated network for the LearnPacker deployment.
resource "azurerm_virtual_network" "learnpacker" {
  name                = "vnet-learnpacker-tf"
  location            = data.azurerm_resource_group.existing.location
  resource_group_name = data.azurerm_resource_group.existing.name
  address_space       = ["10.20.0.0/16"]

  tags = local.common_tags
}

resource "azurerm_subnet" "learnpacker" {
  name                 = "snet-learnpacker-tf"
  resource_group_name  = data.azurerm_resource_group.existing.name
  virtual_network_name = azurerm_virtual_network.learnpacker.name
  address_prefixes     = ["10.20.1.0/24"]
}

# Restrict SSH to the configured public IP.
resource "azurerm_network_security_group" "learnpacker" {
  name                = "nsg-learnpacker-tf"
  location            = data.azurerm_resource_group.existing.location
  resource_group_name = data.azurerm_resource_group.existing.name

  security_rule {
    name                       = "Allow-SSH-From-My-IP"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = var.allowed_ssh_cidr
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Allow-HTTP"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Allow-HTTPS"
    priority                   = 120
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = local.common_tags
}

resource "azurerm_public_ip" "learnpacker" {
  name                = "pip-learnpacker-tf"
  location            = data.azurerm_resource_group.existing.location
  resource_group_name = data.azurerm_resource_group.existing.name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = local.common_tags
}

resource "azurerm_network_interface" "learnpacker" {
  name                = "nic-learnpacker-tf"
  location            = data.azurerm_resource_group.existing.location
  resource_group_name = data.azurerm_resource_group.existing.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.learnpacker.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.learnpacker.id
  }

  tags = local.common_tags
}

resource "azurerm_network_interface_security_group_association" "learnpacker" {
  network_interface_id      = azurerm_network_interface.learnpacker.id
  network_security_group_id = azurerm_network_security_group.learnpacker.id
}

# Deploy the generalized Ubuntu image built by Packer and configured by Ansible.
resource "azurerm_linux_virtual_machine" "learnpacker" {
  name                = var.vm_name
  computer_name       = var.vm_name
  location            = data.azurerm_resource_group.existing.location
  resource_group_name = data.azurerm_resource_group.existing.name
  size                = var.vm_size

  admin_username                  = var.admin_username
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.learnpacker.id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.ssh_public_key
  }

  source_image_id = var.source_image_id

  os_disk {
    name                 = "${var.vm_name}-osdisk"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  tags = local.common_tags
}

locals {
  common_tags = {
    environment = "learning"
    project     = "LearnPacker"
    component   = "terraform-vm-deployment"
    managed_by  = "terraform"
  }
}
