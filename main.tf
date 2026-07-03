module "rg" {
  source = "./modules/resource-group"

  name     = var.resource_group_name
  location = var.location
}

module "network" {
  source = "./modules/network"

  rg_name  = module.rg.name
  location = var.location
}

module "nsg" {
  source = "./modules/nsg"

  rg_name   = module.rg.name
  location  = var.location
  subnet_id = module.network.subnet_id
}

module "lb" {
  source = "./modules/load-balancer"

  rg_name   = module.rg.name
  location  = var.location
}

module "vmss" {
  source = "./modules/vmss"

  rg_name       = module.rg.name
  location      = var.location
  subnet_id     = module.network.subnet_id
  backend_pool  = module.lb.backend_pool_id
  nat_pool_id   = module.lb.nat_pool_id

  admin_username = var.admin_username
  admin_password = var.admin_password
}

module "autoscale" {
  source = "./modules/autoscale"

  vmss_id  = module.vmss.vmss_id
  rg_name  = module.rg.name        
  location = var.location          
}


module "monitor" {
  source = "./modules/monitor"

  rg_name  = module.rg.name
  location = var.location   
}