resource "azurerm_subnet" "myweb_subnet" {
  for_each             = var.instance
  name                 = "${local.resource_name_prefix}-${each.value.subnet_name}"
  resource_group_name  = azurerm_resource_group.my-rg.name
  virtual_network_name = azurerm_virtual_network.web_vnet.name
  address_prefixes     = [each.value.subnet_address_prefix]
}