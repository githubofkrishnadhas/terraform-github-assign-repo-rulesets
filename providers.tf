# # This file configures the Terraform providers and backend settings
# # It defines which providers are required and their version constraints

terraform {
  required_version = ">= 1.0"

  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.0"
    }
  }
}

# Configure the GitHub Provider
provider "github" {
  owner = var.github_organization
  app_auth {
    id              = var.github_app_id                              # or `GITHUB_APP_ID`
    installation_id = var.github_app_installation_id                 # or `GITHUB_APP_INSTALLATION_ID`
    pem_file        = data.azurerm_key_vault_secret.github_pem.value # or `GITHUB_APP_PEM_FILE`
  }
}

provider "azurerm" {
  features {} # Required block for Azure provider, can configure specific features here
}
