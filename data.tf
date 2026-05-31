# Get Keyvault details
data "azurerm_key_vault" "kv" {
  name                = var.azure_kv_name
  resource_group_name = var.azure_resource_group_name
}

# Get the GitHub App Private Key from Azure Key Vault
data "azurerm_key_vault_secret" "github_pem" {
  name         = var.github_app_secret_name
  key_vault_id = data.azurerm_key_vault.kv.id
}

# Get github repository names
data "github_organization" "org" {
  name = var.github_organization
}
