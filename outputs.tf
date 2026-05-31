# This file defines output values that will be displayed after Terraform applies
# Outputs are useful for getting information about created resources

output "github_repositories" {
  value       = data.github_organization.org.repositories
  description = "List of all GitHub repositories in the organization."
}

output "deny_default_branch_rulesets" {
  value = {
    for repo, ruleset in github_repository_ruleset.deny-deleting-default-branch :
    repo => {
      id          = ruleset.id
      name        = ruleset.name
      enforcement = ruleset.enforcement
      target      = ruleset.target
    }
  }
  description = "Deny deleting default branch rulesets by repository"
}

output "no_force_push_rulesets" {
  value = {
    for repo, ruleset in github_repository_ruleset.no-force-push-to-default-branch :
    repo => {
      id          = ruleset.id
      name        = ruleset.name
      enforcement = ruleset.enforcement
      target      = ruleset.target
    }
  }
  description = "No force push rulesets by repository"
}

output "pr_required_rulesets" {
  value = {
    for repo, ruleset in github_repository_ruleset.pr-required-for-default-branch-merge :
    repo => {
      id          = ruleset.id
      name        = ruleset.name
      enforcement = ruleset.enforcement
      target      = ruleset.target
    }
  }
  description = "PR required rulesets by repository"
}

output "github_repos_not_matching_prefixes" {
  value       = local.excluded_repos
  description = "GitHub repos not matching given prefixes"
}

output "github_prefixes" {
  value       = var.github_prefixes
  description = "Prefix values"
}
