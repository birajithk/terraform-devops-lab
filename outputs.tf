output "resource_group_id" {
  value = azurerm_resource_group.lab.id
}

output "subnet_id" {
  value = azurerm_subnet.lab.id
}

output "nsg_id" {
  value = module.nsg.nsg_id
}

output "storage_account_name" {
  value = module.storage.storage_account_name
}

output "storage_account_id" {
  value = module.storage.storage_account_id
}