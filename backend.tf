terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-backend"
    storage_account_name = "tfstac22032003"
    container_name       = "tfstate"
    key                  = "devops_lab.tfstate"
    use_azuread_auth     = true
    use_cli              = true
  }
}