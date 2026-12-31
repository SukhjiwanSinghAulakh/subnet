resource "azurerm_subnet" "subnet" {
  for_each = var.subnets

  name = contains([
    "AzureBastionSubnet",
    "AzureFirewallSubnet",
    "GatewaySubnet",
    "appgw-subnet"
  ], each.value.name) ? each.value.name : "${var.environment}-subnet-${each.value.name}"
  resource_group_name  = data.azurerm_resource_group.rg[each.key].name
  virtual_network_name = data.azurerm_virtual_network.vnet[each.key].name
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
