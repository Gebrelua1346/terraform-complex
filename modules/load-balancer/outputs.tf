output "backend_pool_id" {
  value = azurerm_lb_backend_address_pool.bpool.id
}

output "public_ip" {
  value = azurerm_public_ip.pip.ip_address
}

output "nat_pool_id" {
  value = azurerm_lb_nat_pool.ssh.id
}