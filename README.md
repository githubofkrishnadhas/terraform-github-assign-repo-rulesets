[![terraform-lint](https://github.com/githubofkrishnadhas/terraform-github-assign-repo-rulesets/actions/workflows/terraform-lint.yml/badge.svg)](https://github.com/githubofkrishnadhas/terraform-github-assign-repo-rulesets/actions/workflows/terraform-lint.yml)
[![update-readme](https://github.com/githubofkrishnadhas/terraform-github-assign-repo-rulesets/actions/workflows/update-readme.yml/badge.svg)](https://github.com/githubofkrishnadhas/terraform-github-assign-repo-rulesets/actions/workflows/update-readme.yml)
[![create-release](https://github.com/githubofkrishnadhas/terraform-github-assign-repo-rulesets/actions/workflows/release.yml/badge.svg)](https://github.com/githubofkrishnadhas/terraform-github-assign-repo-rulesets/actions/workflows/release.yml)
[![auto-fill-readme](https://github.com/githubofkrishnadhas/terraform-github-assign-repo-rulesets/actions/workflows/auto-fill-readme.yml/badge.svg)](https://github.com/githubofkrishnadhas/terraform-github-assign-repo-rulesets/actions/workflows/auto-fill-readme.yml)
[![documentation](https://github.com/githubofkrishnadhas/terraform-github-assign-repo-rulesets/actions/workflows/documentation.yml/badge.svg)](https://github.com/githubofkrishnadhas/terraform-github-assign-repo-rulesets/actions/workflows/documentation.yml)

<!-- Space: devwithkrishna -->
<!-- Parent: Terraform -->

<!-- Macro: :toc:
     Template: ac:toc
     Printable: 'false'
     MinLevel: 2 -->

# terraform-github-assign-repo-rulesets

<!-- Include: docs/warning.tpl -->

This Terraform module automatically applies GitHub repository rulesets across repositories in a GitHub organization. It enforces protections such as preventing default branch deletion, blocking force pushes, and requiring pull requests for default branch merges. The module securely retrieves GitHub App credentials from Azure Key Vault and supports excluding repositories using configurable name prefixes. It also provides outputs for applied rulesets and filtered repository lists for easy visibility and auditing.

> [!NOTE]
> A GitHub organization with access to GitHub Pro, Team, or Enterprise features.
> Repository Rulesets / Branch Protection for private repositories are not supported on GitHub Free plans.

:toc:

## 📂 Structure

<!-- BEGIN_REPO_TREE -->
<!-- This section will be replaced automatically by the repo tree -->
<!-- END_REPO_TREE -->

## Documentation

<!-- BEGIN_TF_DOCS -->

## Requirements

| Name                                                                     | Version |
| ------------------------------------------------------------------------ | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement_terraform) | >= 1.0  |
| <a name="requirement_azurerm"></a> [azurerm](#requirement_azurerm)       | >= 4.0  |
| <a name="requirement_github"></a> [github](#requirement_github)          | ~> 6.0  |

## Providers

| Name                                                         | Version |
| ------------------------------------------------------------ | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider_azurerm) | 4.74.0  |
| <a name="provider_github"></a> [github](#provider_github)    | 6.12.1  |

## Modules

No modules.

## Resources

| Name                                                                                                                                                                   | Type        |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------- |
| [github_repository_ruleset.deny-deleting-default-branch](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository_ruleset)         | resource    |
| [github_repository_ruleset.no-force-push-to-default-branch](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository_ruleset)      | resource    |
| [github_repository_ruleset.pr-required-for-default-branch-merge](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository_ruleset) | resource    |
| [azurerm_key_vault.kv](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/key_vault)                                                   | data source |
| [azurerm_key_vault_secret.github_pem](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/key_vault_secret)                             | data source |
| [github_organization.org](https://registry.terraform.io/providers/integrations/github/latest/docs/data-sources/organization)                                           | data source |

## Inputs

| Name                                                                                                            | Description                                      | Type                                                                                                    | Default                                                                                                                                                                                                                                                                                                                       | Required |
| --------------------------------------------------------------------------------------------------------------- | ------------------------------------------------ | ------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :------: |
| <a name="input_azure_kv_name"></a> [azure_kv_name](#input_azure_kv_name)                                        | Azure Key Vault Name                             | `string`                                                                                                | `"ARCHITECTS-KEYVAULT"`                                                                                                                                                                                                                                                                                                       |    no    |
| <a name="input_azure_resource_group_name"></a> [azure_resource_group_name](#input_azure_resource_group_name)    | Azure Resource Group Name                        | `string`                                                                                                | `"ARCHITECTS-KEYVAULT-RG"`                                                                                                                                                                                                                                                                                                    |    no    |
| <a name="input_bypass_actors"></a> [bypass_actors](#input_bypass_actors)                                        | List of GitHub actors to bypass the ruleset      | <pre>list(object({<br> actor_id = string<br> actor_type = string<br> bypass_mode = string<br> }))</pre> | <pre>[<br> {<br> "actor_id": "935769",<br> "actor_type": "Integration",<br> "bypass_mode": "always"<br> },<br> {<br> "actor_id": "717109",<br> "actor_type": "Integration",<br> "bypass_mode": "always"<br> },<br> {<br> "actor_id": "1",<br> "actor_type": "OrganizationAdmin",<br> "bypass_mode": "always"<br> }<br>]</pre> |    no    |
| <a name="input_github_app_id"></a> [github_app_id](#input_github_app_id)                                        | GitHub App Id                                    | `string`                                                                                                | `"935769"`                                                                                                                                                                                                                                                                                                                    |    no    |
| <a name="input_github_app_installation_id"></a> [github_app_installation_id](#input_github_app_installation_id) | GitHub App Installation Id                       | `string`                                                                                                | `"52428182"`                                                                                                                                                                                                                                                                                                                  |    no    |
| <a name="input_github_app_secret_name"></a> [github_app_secret_name](#input_github_app_secret_name)             | GitHub App Private Key Name                      | `string`                                                                                                | `"github-app-private-key"`                                                                                                                                                                                                                                                                                                    |    no    |
| <a name="input_github_organization"></a> [github_organization](#input_github_organization)                      | GitHub organization Name                         | `string`                                                                                                | `"devwithkrishna"`                                                                                                                                                                                                                                                                                                            |    no    |
| <a name="input_github_prefixes"></a> [github_prefixes](#input_github_prefixes)                                  | GitHub prefix list to exclude repos from ruleset | `list(string)`                                                                                          | <pre>[<br> "azure"<br>]</pre>                                                                                                                                                                                                                                                                                                 |    no    |

## Outputs

| Name                                                                                                                                      | Description                                          |
| ----------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| <a name="output_deny_default_branch_rulesets"></a> [deny_default_branch_rulesets](#output_deny_default_branch_rulesets)                   | Deny deleting default branch rulesets by repository  |
| <a name="output_github_prefixes"></a> [github_prefixes](#output_github_prefixes)                                                          | Prefix values                                        |
| <a name="output_github_repos_not_matching_prefixes"></a> [github_repos_not_matching_prefixes](#output_github_repos_not_matching_prefixes) | GitHub repos not matching given prefixes             |
| <a name="output_github_repositories"></a> [github_repositories](#output_github_repositories)                                              | List of all GitHub repositories in the organization. |
| <a name="output_no_force_push_rulesets"></a> [no_force_push_rulesets](#output_no_force_push_rulesets)                                     | No force push rulesets by repository                 |
| <a name="output_pr_required_rulesets"></a> [pr_required_rulesets](#output_pr_required_rulesets)                                           | PR required rulesets by repository                   |

<!-- END_TF_DOCS -->

## How to generate this README

This README section is automatically generated using [terraform-docs](https://terraform-docs.io/) a powerful documentation generator for Terraform modules.

It parses your module’s variables, outputs, providers, and resources to produce consistent and up-to-date Markdown documentation directly inside your README file.

Execute below to generate latest docs

```bash
terraform-docs markdown table --output-file README.md --output-mode inject .
```

This repository is maintained by **githubofkrishnadhas**.

<!-- Include: docs/footer.tpl -->
