resource "azurerm_monitor_autoscale_setting" "autoscale" {
  name                = "vmss-autoscale"
  location            = var.location
  resource_group_name = var.rg_name
  target_resource_id  = var.vmss_id

  profile {
    name = "default"

    capacity {
      default = 2
      minimum = 1
      maximum = 5
    }

    rule {
      metric_trigger {
        metric_name        = "Percentage CPU"
        metric_resource_id = var.vmss_id
        operator           = "GreaterThan"
        threshold          = 70
        time_aggregation   = "Average"
        statistic          = "Average"
        time_grain         = "PT1M"
        time_window        = "PT5M"
      }

      scale_action {
        direction = "Increase"
        type      = "ChangeCount"
        value     = "1"
        cooldown  = "PT5M"
      }
    }
  }
}