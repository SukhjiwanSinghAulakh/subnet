output "subnet_ids" {
  description = "Subnet IDs"

  value = {
    for key, subnet in azurerm_subnet.subnet :
    key => subnet.id
  }
}

output "subnet_names" {
  value = {
    for key, subnet in azurerm_subnet.subnet :
    key => subnet.name
  }
}

output "subnet_address_prefixes" {
  value = {
    for key, subnet in azurerm_subnet.subnet :
    key => subnet.address_prefixes
  }
}
