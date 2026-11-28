provider "azurerm" {
  features {}

  # azurerm 5 registers no resource providers by default. Public IPs and prefixes need
  # Microsoft.Network; the resource group needs none.
  resource_providers_to_register = [
    "Microsoft.Network",
  ]

  storage_use_azuread = true
  use_oidc            = true
}
