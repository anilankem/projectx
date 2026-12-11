resource "azurerm_virtual_network" "web_vnet" {
  name                = "${local.resource_name_prefix}-${var.vnet_name}"
  resource_group_name = azurerm_resource_group.my-rg.name
  location            = azurerm_resource_group.my-rg.location
  address_space       = var.vnet_address_space
  tags                = local.project_tags

}