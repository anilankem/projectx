/* resource "azurerm_public_ip" "my_public_ip" {
    for_each = var.instance
  name                = "${local.resource_name_prefix}-${each.key}-public-ip"
  resource_group_name = azurerm_resource_group.my-rg.name
  location            = azurerm_resource_group.my-rg.location
  allocation_method   = "Static"
  sku = "Standard"
  tags = local.project_tags  
}

 */