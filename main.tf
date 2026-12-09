resource "azurerm_application_load_balancer_frontend" "application_load_balancer_frontends" {
  for_each = var.application_load_balancer_frontends

  application_load_balancer_id = each.value.application_load_balancer_id
  name                         = each.value.name
  tags                         = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

