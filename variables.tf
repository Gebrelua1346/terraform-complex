variable "location" {
  default = "Germany West Central"
}

variable "resource_group_name" {
  default = "vmss-lab-rg"
}

variable "admin_username" {
  default = "azureuser"
}

variable "admin_password" {
  sensitive = true
}