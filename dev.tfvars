resource_group_name = "anilankem-rg"
location            = "East US"
vnet_name           = "kyn-vnet"
vnet_address_space = ["172.31.0.0/16"]
env                 = "dev1"
bussiness_unit      = "it"

instance = {
  "vm1" = {
    subnet_name           = "web-subnet1"
    subnet_address_prefix = "172.31.1.0/24"
    zone                  = "1"
    vm_size               = "Standard_D2als_v6"

  }
}