resource "azurerm_network_interface" "my_nic" {
  for_each            = var.instance
  name                = "${local.resource_name_prefix}-${each.key}-nic"
  location            = azurerm_resource_group.my-rg.location
  resource_group_name = azurerm_resource_group.my-rg.name

  ip_configuration {
    name                          = "${each.key}-ipconfig"
    subnet_id                     = azurerm_subnet.myweb_subnet[each.key].id
    private_ip_address_allocation = "Dynamic"
    # public_ip_address_id = azurerm_public_ip.my_public_ip[each.key].id

  }

  tags = local.project_tags
}