terraform{
    required_providers {
      azurerm = {
        source = "hashicorp/azurerm"
        version = "4.54.0"
      }
    }
}

provider "azurerm" {
    features {}
      
    subscription_id = "99638750-18b7-4eee-9605-11cdf31392ef"
  
}