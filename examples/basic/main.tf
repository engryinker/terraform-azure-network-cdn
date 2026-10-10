terraform {
  required_version = ">= 1.7.0"
}

module "network-cdn" {
  source = "../.."

  resource_group_name = "rg-example"
  location            = "eastus"
  tags = {
    environment = "dev"
  }

  cdn_profiles = {} # see README Inputs table / upstream module docs for the per-entry schema
}
