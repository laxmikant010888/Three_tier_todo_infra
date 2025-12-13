module "rg-p"{
    source = "../Module/RG"
    rgs = var.rgs-prod
  
}

module "vnet-p"{
    source = "../Module/VNET"
    vnets = var.vnets-prod
    depends_on = [ module.rg-p ]
}


module "subnet-p" {

    source = "../Module/SUBNET"

    subnets = var.subnets-prod

    depends_on = [ module.rg-p, module.vnet-p]
  
}


module "nsg-p" {
    source = "../Module/NSG"
    nsgs = var.nsgs-prod
    depends_on = [ module.rg-p ]
  
}
  
module "nic-p" {

    source = "../Module/NIC"

    nics = var.nics-prod

    depends_on = [ module.rg-p,module.vnet-p,module.subnet-p ]
  
}


module "vm-p" {
    source = "../Module/VM"
    vms = var.vms-prod
    depends_on = [ module.rg-p, module.vnet-p, module.subnet-p,module.nic-p ]
  
}




module "public_ip" {
  source     = "../Module/PIP"
  public_ips = var.public_ips
  depends_on = [ module.rg-p ]
}



# # Map of NICs to Public IPs (sirf web NICs)
# module "nic-p" {
#   source = "../Module/NIC"

#   nics = var.nics-prod

#   # Only web NICs get Public IP
#   public_ip_map = {
#     web-nic1 = module.public_ip.pip_ids["pip-web-1"]
#     web-nic2 = module.public_ip.pip_ids["pip-web-2"]
#   }

#   depends_on = [ module.rg-p, module.vnet-p, module.subnet-p ]
# }




# output "public_ip_debug" {
#   value = module.public_ip.pip_ids
# }
