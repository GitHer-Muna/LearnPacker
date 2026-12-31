output "vm_name" {
  description = "Name of the deployed LearnPacker VM."
  value       = azurerm_linux_virtual_machine.learnpacker.name
}

output "vm_public_ip" {
  description = "Public IP address of the LearnPacker VM."
  value       = azurerm_public_ip.learnpacker.ip_address
}

output "vm_private_ip" {
  description = "Private IP address of the LearnPacker VM."
  value       = azurerm_network_interface.learnpacker.private_ip_address
}

output "ssh_command" {
  description = "SSH command for connecting to the VM."
  value       = "ssh ${var.admin_username}@${azurerm_public_ip.learnpacker.ip_address}"
}

output "website_url" {
  description = "Nginx website URL."
  value       = "http://${azurerm_public_ip.learnpacker.ip_address}"
}
