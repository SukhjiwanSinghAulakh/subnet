resource "azurerm_subnet" "subnet" {
  for_each = var.subnets

  name                 = "${lower(var.environment)}-snet-${each.value.name}"
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes

  timeouts {
    create = each.value.timeouts.create
    read   = each.value.timeouts.read
    update = each.value.timeouts.update
    delete = each.value.timeouts.delete
  }

  lifecycle {
    precondition {
      condition     = length(each.value.address_prefixes) > 0
      error_message = "At least one subnet address prefix is required."
    }
  }
}
