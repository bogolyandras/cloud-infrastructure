provider "github" {
  owner = "bogolyandras"
}

resource "github_repository" "cloud_infrastructure" {
  name        = "cloud-infrastructure"
  description = "OpenTofu configuration for my personal infrastructure on AWS, bunny.net and GitHub"
  visibility  = "public"

  has_issues   = true
  has_projects = false
  has_wiki     = false

  delete_branch_on_merge = true

  archive_on_destroy = true
  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository_vulnerability_alerts" "cloud_infrastructure" {
  repository = github_repository.cloud_infrastructure.name
  enabled    = true
}

resource "github_repository_dependabot_security_updates" "cloud_infrastructure" {
  repository = github_repository.cloud_infrastructure.name
  enabled    = true

  depends_on = [github_repository_vulnerability_alerts.cloud_infrastructure]
}

resource "github_repository" "personal_website_astro" {
  name         = "personal-website-astro"
  description  = "Source of my personal website, built with Astro"
  homepage_url = "https://www.bogolyandras.com"
  visibility   = "public"

  has_issues   = true
  has_projects = false
  has_wiki     = false

  delete_branch_on_merge = true

  archive_on_destroy = true
  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository_vulnerability_alerts" "personal_website_astro" {
  repository = github_repository.personal_website_astro.name
  enabled    = true
}

resource "github_repository_dependabot_security_updates" "personal_website_astro" {
  repository = github_repository.personal_website_astro.name
  enabled    = true

  depends_on = [github_repository_vulnerability_alerts.personal_website_astro]
}

resource "github_repository" "kapu_idp_go" {
  name        = "kapu-idp-go"
  description = "Minimal identity provider and authentication module written in Go"
  visibility  = "public"

  has_issues   = true
  has_projects = false
  has_wiki     = false

  delete_branch_on_merge = true

  archive_on_destroy = true
  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository_vulnerability_alerts" "kapu_idp_go" {
  repository = github_repository.kapu_idp_go.name
  enabled    = true
}

resource "github_repository_dependabot_security_updates" "kapu_idp_go" {
  repository = github_repository.kapu_idp_go.name
  enabled    = true

  depends_on = [github_repository_vulnerability_alerts.kapu_idp_go]
}

resource "github_repository" "terraform_provider_kapu" {
  name        = "terraform-provider-kapu"
  description = "Terraform and OpenTofu provider for kapu"
  visibility  = "public"

  has_issues   = true
  has_projects = false
  has_wiki     = false

  delete_branch_on_merge = true

  archive_on_destroy = true
  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository_vulnerability_alerts" "terraform_provider_kapu" {
  repository = github_repository.terraform_provider_kapu.name
  enabled    = true
}

resource "github_repository_dependabot_security_updates" "terraform_provider_kapu" {
  repository = github_repository.terraform_provider_kapu.name
  enabled    = true

  depends_on = [github_repository_vulnerability_alerts.terraform_provider_kapu]
}

resource "github_repository" "kapu_idp_admin_fe" {
  name        = "kapu-idp-admin-fe"
  description = "Admin frontend for the kapu identity provider"
  visibility  = "public"

  has_issues   = true
  has_projects = false
  has_wiki     = false

  delete_branch_on_merge = true

  archive_on_destroy = true
  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository_vulnerability_alerts" "kapu_idp_admin_fe" {
  repository = github_repository.kapu_idp_admin_fe.name
  enabled    = true
}

resource "github_repository_dependabot_security_updates" "kapu_idp_admin_fe" {
  repository = github_repository.kapu_idp_admin_fe.name
  enabled    = true

  depends_on = [github_repository_vulnerability_alerts.kapu_idp_admin_fe]
}

resource "github_repository" "bunny_blue_green_deploy" {
  name        = "bunny-blue-green-deploy"
  description = "Blue/green deployment of static websites to bunny.net"
  visibility  = "public"

  has_issues   = true
  has_projects = false
  has_wiki     = false

  delete_branch_on_merge = true

  archive_on_destroy = true
  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository_vulnerability_alerts" "bunny_blue_green_deploy" {
  repository = github_repository.bunny_blue_green_deploy.name
  enabled    = true
}

resource "github_repository_dependabot_security_updates" "bunny_blue_green_deploy" {
  repository = github_repository.bunny_blue_green_deploy.name
  enabled    = true

  depends_on = [github_repository_vulnerability_alerts.bunny_blue_green_deploy]
}

resource "github_repository" "tictactoe_web" {
  name        = "tictactoe-web"
  description = "Tic-tac-toe web application"
  visibility  = "public"

  has_issues   = true
  has_projects = false
  has_wiki     = false

  delete_branch_on_merge = true

  archive_on_destroy = true
  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository_vulnerability_alerts" "tictactoe_web" {
  repository = github_repository.tictactoe_web.name
  enabled    = true
}

resource "github_repository_dependabot_security_updates" "tictactoe_web" {
  repository = github_repository.tictactoe_web.name
  enabled    = true

  depends_on = [github_repository_vulnerability_alerts.tictactoe_web]
}

import {
  to = github_repository.tictactoe_desktop
  id = "tictactoe-desktop"
}

import {
  to = github_repository_vulnerability_alerts.tictactoe_desktop
  id = "tictactoe-desktop"
}

import {
  to = github_repository_dependabot_security_updates.tictactoe_desktop
  id = "tictactoe-desktop"
}

resource "github_repository" "tictactoe_desktop" {
  name        = "tictactoe-desktop"
  description = "Tic-tac-toe desktop application"
  visibility  = "public"

  has_issues   = true
  has_projects = false
  has_wiki     = false

  delete_branch_on_merge = true

  archive_on_destroy = true
  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository_vulnerability_alerts" "tictactoe_desktop" {
  repository = github_repository.tictactoe_desktop.name
  enabled    = true
}

resource "github_repository_dependabot_security_updates" "tictactoe_desktop" {
  repository = github_repository.tictactoe_desktop.name
  enabled    = true

  depends_on = [github_repository_vulnerability_alerts.tictactoe_desktop]
}
