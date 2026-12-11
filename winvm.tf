
#run terraform destroy 
#you need to go to vm.tf file and disable it. in the starting of the code or line /*    and at the end put */
/* 
  #then create a new file win.tf copy from line 5 till 27
  resource "azurerm_windows_virtual_machine" "win-vm" {
  name                = "${local.resource_name_prefix}-webvm"
  location            = azurerm_resource_group.my-rg.location#this vnet need a location
  resource_group_name = azurerm_resource_group.my-rg.name  
  size                = "Standard_D2als_v6"
  admin_username      = "anilankem"
  admin_password      = "Int3rn3t@Bu5"

  network_interface_ids = [
    azurerm_network_interface.my_nic.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "microsoftwindowsdesktop"
    offer     = "windows-11"
    sku       = "win11-25h2-pro"
    version   = "latest"
  }
    }

    #exercise
  1. change the nic card refrence to your refrence currently it is showing example change to your nic refrence
  2. source image refrence it is showing windows 2016 server change it to windows11
  a. change the publisher 
  b. change the offer
  c. change the sku
  3. then do terraform apply this will create your windows vm
  4. go inside your resource group sap-dev-rg-kyn-yourname
  5. once inside your resource group click on windows machine at the top click on connect download the rdp file
  6. login to the windows machine  */



  