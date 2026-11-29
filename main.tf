resource "azurerm_resource_group" "lab" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "lab" {
  name                = "vnet-devops-lab"
  resource_group_name = azurerm_resource_group.lab.name
  location            = azurerm_resource_group.lab.location
  address_space       = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "lab" {
  name                 = "snet-devops-lab"
  virtual_network_name = azurerm_virtual_network.lab.name
  resource_group_name  = azurerm_virtual_network.lab.resource_group_name
  address_prefixes     = ["10.0.1.0/24"]
}

module "nsg" {
  source              = "./modules/nsg"
  nsg_name            = var.nsg_name
  resource_group_name = azurerm_resource_group.lab.name
  location            = azurerm_resource_group.lab.location
  security_rules      = var.security_rules
}

resource "azurerm_subnet_network_security_group_association" "lab" {
  subnet_id                 = azurerm_subnet.lab.id
  network_security_group_id = module.nsg.nsg_id
}

module "storage" {
  source                   = "./modules/storage"
  storage_account_name     = var.storage_account_name
  account_tier             = var.account_tier
  account_kind             = var.account_kind
  account_replication_type = var.account_replication_type
  resource_group_name      = azurerm_resource_group.lab.name
  location                 = azurerm_resource_group.lab.location
}