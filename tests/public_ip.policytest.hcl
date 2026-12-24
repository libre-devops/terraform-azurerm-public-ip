policytest {
  targets = ["public_ip.policy.hcl"]
}

# What the module builds when only the required inputs are given.
resource "azurerm_public_ip" "module_defaults" {
  attrs = {
    sku                  = "Standard"
    ddos_protection_mode = "VirtualNetworkInherited"
  }
}

resource "azurerm_public_ip" "standard_v2" {
  attrs = {
    sku                  = "StandardV2"
    ddos_protection_mode = "VirtualNetworkInherited"
  }
}

resource "azurerm_public_ip" "own_ddos_protection" {
  attrs = {
    sku                  = "Standard"
    ddos_protection_mode = "Enabled"
  }
}

# The provider refuses a new Basic address, but one that is already there stays in the plan unchanged.
resource "azurerm_public_ip" "existing_basic" {
  expect_failure = true
  meta           = { operation = "no-op" }
  attrs = {
    sku                  = "Basic"
    ddos_protection_mode = "VirtualNetworkInherited"
  }
}

resource "azurerm_public_ip" "ddos_protection_off" {
  expect_failure = true
  attrs = {
    sku                  = "Standard"
    ddos_protection_mode = "Disabled"
  }
}
