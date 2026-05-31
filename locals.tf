# Filter repositories from the GitHub organization that match any of the configured prefixes

locals {
  excluded_repos = length(var.github_prefixes) == 0 ? [
    for repo in data.github_organization.org.repositories :
    split("/", repo)[1]
    ] : [
    for repo in data.github_organization.org.repositories :
    split("/", repo)[1]
    if !anytrue([
      for prefix in var.github_prefixes :
      startswith(split("/", repo)[1], prefix)
    ])
  ]
}
