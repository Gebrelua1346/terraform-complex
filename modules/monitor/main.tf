resource "azurerm_log_analytics_workspace" "log" {
  name                = "vmss-log-workspace"
  location            = "Germany West Central"
  resource_group_name = var.rg_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}
