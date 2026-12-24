# The secure defaults of this module's public IP addresses. In an HCP Terraform or Terraform Enterprise
# policy set they check every azurerm_public_ip in a plan, whichever module or resource block it comes from.
policy {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 5.0.0, < 6.0.0"
    }
  }
}

resource_policy "azurerm_public_ip" "not_basic_sku" {
  enforcement_level = "advisory"

  enforce {
    condition     = attrs.sku == "Standard" || attrs.sku == "StandardV2"
    error_message = "Set sku to Standard, so that inbound traffic is closed until a network security group allows it. Basic is retired. Changing sku here replaces the address: to keep it, upgrade it in Azure first."
  }
}

resource_policy "azurerm_public_ip" "ddos_protection_not_disabled" {
  enforcement_level = "advisory"

  enforce {
    condition     = attrs.ddos_protection_mode == "VirtualNetworkInherited" || attrs.ddos_protection_mode == "Enabled"
    error_message = "Set ddos_protection_mode to VirtualNetworkInherited, so that the address follows the DDoS protection of its virtual network, or to Enabled, so that it is protected on its own. Ignore this if the address is left out of DDoS protection on purpose."
  }
}
