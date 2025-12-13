variable "rgs-prod" {}

variable "vnets-prod" {
  
}

variable "subnets-prod" {
  
}

variable "nsgs-prod" {
  
}


 variable "nics-prod" {}

variable "vms-prod" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    size                = string
    admin_username      = string
    admin_password      = string
    nic_id              = string
  }))
}





variable "public_ips" {
  
}