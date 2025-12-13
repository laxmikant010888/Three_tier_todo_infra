rgs-prod = {
    rg1 = {
        name = "rg-monolithic-prod"
        location = "centralindia"
    }
}


vnets-prod = {

    vnet1 = {
        name = "vnet-monolithic-prod"
        location = "centralindia"
        resource_group_name = "rg-monolithic-prod"
        address_space = ["10.0.0.0/16"]
        
}
}

subnets-prod = {
    sub1 = {
        name = "snet-web"
        resource_group_name = "rg-monolithic-prod"
        virtual_network_name = "vnet-monolithic-prod"
        address_prefixes = ["10.0.1.0/24"]
    }

    sub2 = {
        name = "snet-app"
        resource_group_name = "rg-monolithic-prod"
        virtual_network_name = "vnet-monolithic-prod"
        address_prefixes = ["10.0.2.0/24"]
    }

    sub3 = {
        name = "snet-db"
        resource_group_name = "rg-monolithic-prod"
        virtual_network_name = "vnet-monolithic-prod"
        address_prefixes = ["10.0.3.0/24"]
    }


}

nsgs-prod = {
    nsg1 = {

  name                = "nsg-web"
  location            = "centralindia"
  resource_group_name = "rg-monolithic-prod"

    }


nsg2 = {
  name                = "nsg-app"
  location            = "centralindia"
  resource_group_name = "rg-monolithic-prod"

}

nsg3 = {
  name                = "nsg-db"
  location            = "centralindia"
  resource_group_name = "rg-monolithic-prod"

}

} 
    


nics-prod = {
  nic1 = {
    name       = "web-nic1"
    location   = "centralindia"
    resource_group_name    = "rg-monolithic-prod"
    private_ip_address_allocation = "Dynamic"
    subnet_id  = "/subscriptions/99638750-18b7-4eee-9605-11cdf31392ef/resourceGroups/rg-monolithic-prod/providers/Microsoft.Network/virtualNetworks/vnet-monolithic-prod/subnets/sub1"
  }

   nic2 = {
    name       = "web-nic2"
    location   = "centralindia"
    resource_group_name    = "rg-monolithic-prod"
    private_ip_address_allocation = "Dynamic"
    subnet_id  = "/subscriptions/99638750-18b7-4eee-9605-11cdf31392ef/resourceGroups/rg-monolithic-prod/providers/Microsoft.Network/virtualNetworks/vnet-monolithic-prod/subnets/sub1"
  }

 nic3 = {
    name       = "App-nic1"
    location   = "centralindia"
    resource_group_name    = "rg-monolithic-prod"
    private_ip_address_allocation = "Dynamic"
    subnet_id  = "/subscriptions/99638750-18b7-4eee-9605-11cdf31392ef/resourceGroups/rg-monolithic-prod/providers/Microsoft.Network/virtualNetworks/vnet-monolithic-prod/subnets/sub2"
  }

 nic4 = {
    name       = "App-nic2"
    location   = "centralindia"
    resource_group_name    = "rg-monolithic-prod"
    private_ip_address_allocation = "Dynamic"
    subnet_id  = "/subscriptions/99638750-18b7-4eee-9605-11cdf31392ef/resourceGroups/rg-monolithic-prod/providers/Microsoft.Network/virtualNetworks/vnet-monolithic-prod/subnets/sub2"
  }

   nic5 = {
    name       = "db-nic1"
    location   = "centralindia"
    resource_group_name    = "rg-monolithic-prod"
    private_ip_address_allocation = "Dynamic"
    subnet_id  = "/subscriptions/99638750-18b7-4eee-9605-11cdf31392ef/resourceGroups/rg-monolithic-prod/providers/Microsoft.Network/virtualNetworks/vnet-monolithic-prod/subnets/sub3"
  }
}

vms-prod = {
  vm1 = {
    name                = "web-vm1"
    location            = "centralindia"
    resource_group_name = "rg-monolithic-prod"
    size                = "Standard_F2"
    admin_username      = "webvm1"
    admin_password      = "Password@1234"
    nic_id              = "/subscriptions/99638750-18b7-4eee-9605-11cdf31392ef/resourceGroups/rg-monolithic-prod/providers/Microsoft.Network/networkInterfaces/web-nic1"
  }

  vm2 = {
    name                = "web-vm2"
    location            = "centralindia"
    resource_group_name = "rg-monolithic-prod"
    size                = "Standard_F2"
    admin_username      = "webvm1"
    admin_password      = "Password@1234"
    nic_id              = "/subscriptions/99638750-18b7-4eee-9605-11cdf31392ef/resourceGroups/rg-monolithic-prod/providers/Microsoft.Network/networkInterfaces/web-nic2"
  }

    vm3 = {
    name                = "App-vm1"
    location            = "centralindia"
    resource_group_name = "rg-monolithic-prod"
    size                = "Standard_F2"
    admin_username      = "appvm1"
    admin_password      = "Password@1234"
    nic_id              = "/subscriptions/99638750-18b7-4eee-9605-11cdf31392ef/resourceGroups/rg-monolithic-prod/providers/Microsoft.Network/networkInterfaces/app-nic1"
  }

      vm4 = {
    name                = "App-vm2"
    location            = "centralindia"
    resource_group_name = "rg-monolithic-prod"
    size                = "Standard_F2"
    admin_username      = "appvm2"
    admin_password      = "Password@1234"
    nic_id              = "/subscriptions/99638750-18b7-4eee-9605-11cdf31392ef/resourceGroups/rg-monolithic-prod/providers/Microsoft.Network/networkInterfaces/app-nic2"
  }

        vm5 = {
    name                = "db-vm"
    location            = "centralindia"
    resource_group_name = "rg-monolithic-prod"
    size                = "Standard_F2"
    admin_username      = "dbvm"
    admin_password      = "Password@1234"
    nic_id              = "/subscriptions/99638750-18b7-4eee-9605-11cdf31392ef/resourceGroups/rg-monolithic-prod/providers/Microsoft.Network/networkInterfaces/db-nic1"
  }
}

   



public_ips = {
  pip-web-1 = {
    name                = "pip-web1"
    location            = "centralindia"
    resource_group_name = "rg-monolithic-prod"
  }

  pip-web-2 = {
    name                = "pip-web2"
    location            = "centralindia"
    resource_group_name = "rg-monolithic-prod"
  }
}








