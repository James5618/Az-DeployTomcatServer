output "public_ip_address" {
  description = "Public IP address of the Tomcat web app VM"
  value       = azurerm_public_ip.pip.ip_address
}

output "vm_name" {
  description = "Name of the virtual machine"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "resource_group_name" {
  description = "Name of the resource group"
  value       = local.rg_name
}

output "ssh_command" {
  description = "SSH command to connect to the VM"
  value       = "ssh ${var.admin_username}@${azurerm_public_ip.pip.ip_address}"
}

output "web_app_url" {
  description = "URL to access the Tomcat web app via httpd proxy"
  value       = "http://${azurerm_public_ip.pip.ip_address}"
}
