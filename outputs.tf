output "vmss_id" {
  value = module.vmss.vmss_id
}

output "public_ip" {
  value = module.lb.public_ip
}
