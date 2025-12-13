#variable "nics" {}


  




variable "nics" {
  type = map(object({
    name                          = string
    location                      = string
    resource_group_name           = string
    subnet_id                     = string
    private_ip_address_allocation = string
    public_ip_id                  = optional(string)
  }))
}


variable "public_ip_map" {
  type = map(string)
  default = {}
}
