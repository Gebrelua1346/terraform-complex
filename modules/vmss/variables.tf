variable "rg_name" {}
variable "location" {}
variable "subnet_id" {}
variable "backend_pool" {}
variable "nat_pool_id" {
  type = string
}
variable "admin_username" {}
variable "admin_password" {
  sensitive = true
}

