##create a new file vm.tf copy from line 2 till 33
resource "azurerm_linux_virtual_machine" "web_vm" {
  for_each            = var.instance
  name                = "${local.resource_name_prefix}-${each.key}-webvm"
  location            = azurerm_resource_group.my-rg.location #this vnet need a location
  resource_group_name = azurerm_resource_group.my-rg.name
  size                = each.value.vm_size
  zone                = each.value.zone
  admin_username      = "azureuser"
  network_interface_ids = [
    azurerm_network_interface.my_nic[each.key].id,
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("${path.module}/ssh-keys/terraform-azure.pem.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "ubuntu-pro"
    version   = "latest"
  }
  custom_data = filebase64("${path.module}/app.sh")
}

# output "web_vm_public_ip" {
#  value = {
#     for key, ip in azurerm_public_ip.my_public_ip : key => ip.ip_address
#  }
# }
