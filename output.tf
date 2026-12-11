output "rgname" {
  description = "our rg group name"
  value       = azurerm_resource_group.my-rg.name

}

output "vnetname" {
  description = "our rg group name"
  value       = azurerm_virtual_network.web_vnet.name

}


output "lb_public_ip" {
  description = "lb public ip"
  value       = azurerm_public_ip.lb_public_ip.ip_address

}