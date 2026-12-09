provider "github" {
  token = var.github_token
}


resource "github_repository" "terraform_associate" {
  allow_merge_commit          = false
  allow_rebase_merge          = true
  allow_squash_merge          = true
  allow_update_branch         = true
  description                 = "Repository for Terraform Associate study"
  has_issues                  = false
  has_projects                = true
  has_wiki                    = true
  is_template                 = false
  license_template            = null
  name                        = "terraform-associate"
  visibility                  = "public"
}

resource "github_branch" "main" {
  repository = github_repository.terraform_associate.name
  branch     = "main"
}

resource "github_branch_protection" "main" {
  repository_id = github_repository.terraform_associate.node_id
  pattern       = "main"

  required_pull_request_reviews {
    dismiss_stale_reviews          = true
    require_code_owner_reviews     = true
    required_approving_review_count = 1
  }

  required_status_checks {
    strict   = true
    contexts = []
  }
}

resource "github_branch" "study_branch" {
  repository = github_repository.terraform_associate.name
  branch     = "study-branch"
  source_branch = github_branch.main.branch
}
