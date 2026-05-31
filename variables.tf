variable "github_organization" {
  description = "GitHub organization Name"
  type        = string
}

variable "github_app_id" {
  description = "GitHub App Id"
  type        = string
}

variable "github_app_installation_id" {
  description = "GitHub App Installation Id"
  type        = string
}

variable "github_prefixes" {
  description = "GitHub prefix list to exclude repos from ruleset"
  type        = list(string)
}

variable "azure_kv_name" {
  description = "Azure Key Vault Name"
  type        = string
}

variable "azure_resource_group_name" {
  description = "Azure Resource Group Name"
  type        = string
}

variable "github_app_secret_name" {
  description = "GitHub App Private Key Name"
  type        = string
}

variable "bypass_actors" {
  description = "List of GitHub actors to bypass the ruleset"

  type = list(object({
    actor_id    = string
    actor_type  = string
    bypass_mode = string
  }))
}
