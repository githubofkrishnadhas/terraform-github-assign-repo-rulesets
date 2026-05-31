# # Github repository rulesets

# This ruleset actively prevents the deletion of the default branch (e.g., main or master) across all repositories in the GitHub organization.
resource "github_repository_ruleset" "deny-deleting-default-branch" {
  for_each    = toset(local.excluded_repos)
  name        = "Deny Deletion of Default Branch"
  enforcement = "active"
  target      = "branch"
  repository  = each.key
  # rule to deny deletion of default branch
  rules {
    deletion = true
  }
  # include default branches and exclude nothing
  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }
  dynamic "bypass_actors" {
    for_each = var.bypass_actors
    content {
      actor_id    = bypass_actors.value["actor_id"]
      actor_type  = bypass_actors.value["actor_type"]
      bypass_mode = bypass_actors.value["bypass_mode"]
    }
  }
}

# This rulesets enures a PR is required to merge to default branch
resource "github_repository_ruleset" "pr-required-for-default-branch-merge" {
  for_each    = toset(local.excluded_repos)
  name        = "PR is required for default branch merge"
  enforcement = "disabled"
  target      = "branch"
  repository  = each.key

  # rule to prevent force push to default branch
  rules {
    pull_request {
      allowed_merge_methods           = ["merge", "rebase", "squash"]
      require_code_owner_review       = true
      require_last_push_approval      = true
      required_approving_review_count = 1
    }
  }

  # include default branches and exclude nothing
  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }

  }

  dynamic "bypass_actors" {
    for_each = var.bypass_actors
    content {
      actor_id    = bypass_actors.value["actor_id"]
      actor_type  = bypass_actors.value["actor_type"]
      bypass_mode = bypass_actors.value["bypass_mode"]
    }
  }
}

# This rulesets prevents force push to default branch
resource "github_repository_ruleset" "no-force-push-to-default-branch" {
  for_each    = toset(local.excluded_repos)
  name        = "Force push to default branch not allowed"
  enforcement = "active"
  target      = "branch"
  repository  = each.key

  # rule to prevent force push to default branch
  rules {
    non_fast_forward = true
  }

  # include default branches and exclude matching repos
  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }

  }

  dynamic "bypass_actors" {
    for_each = var.bypass_actors
    content {
      actor_id    = bypass_actors.value["actor_id"]
      actor_type  = bypass_actors.value["actor_type"]
      bypass_mode = bypass_actors.value["bypass_mode"]
    }
  }
}
