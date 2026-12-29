output "subnet_ids" {
  description = "IDs of created Subnets"

  value = {
    for key, subnet in azurerm_subnet.subnet :
    key => subnet.id
  }
}

output "subnet_names" {
  description = "Names of created Subnets"

  value = {
    for key, subnet in azurerm_subnet.subnet :
    key => subnet.name
  }
}
