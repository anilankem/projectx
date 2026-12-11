resource_group_name = "anilankem-rg"
location            = "East US"
vnet_name           = "kyn-vnet"
vnet_address_space = ["10.0.0.0/16"]
env                 = "prod"
bussiness_unit      = "it"

instance = {
  "vm1" = {
    subnet_name           = "web-subnet1"
    subnet_address_prefix = "10.0.1.0/24"
    zone                  = "1"
    vm_size               = "Standard_D2als_v6"

  }

  "vm2" = {
    subnet_name = "app-subnet"
    subnet_address_prefix = "10.0.2.0/24"
    zone = "2"
    vm_size = "Standard_D2als_v6"
  }
}