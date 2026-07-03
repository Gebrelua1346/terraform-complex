resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
  name                = "vmss"
  location            = var.location
  resource_group_name = var.rg_name
  sku                 = "Standard_B1s"
  instances           = 2
  
  admin_username = var.admin_username
  admin_password = var.admin_password

  disable_password_authentication = false


  network_interface {
    name    = "nic"
    primary = true

    ip_configuration {
      name      = "ipconfig"
      subnet_id = var.subnet_id

      load_balancer_backend_address_pool_ids = [
        var.backend_pool
      ]

      
      load_balancer_inbound_nat_rules_ids = [
        var.nat_pool_id
      ]
    }
  }



  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}