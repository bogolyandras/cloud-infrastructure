module "auth_admin_bogolyandras_com_deploy" {
  source = "../modules/bunny_static_website_deploy"

  repository = github_repository.kapu_idp_admin_fe.name
  website    = module.auth_admin_bogolyandras_com
  api_key    = var.bunnynet_api_key
}

# Build-time configuration of the admin frontend (public values, baked into the bundle)
resource "github_actions_variable" "kapu_idp_admin_fe_public_issuer" {
  repository    = github_repository.kapu_idp_admin_fe.name
  variable_name = "PUBLIC_ISSUER"
  value         = "https://auth.cestlavie.ovh"
}

resource "github_actions_variable" "kapu_idp_admin_fe_public_client_id" {
  repository    = github_repository.kapu_idp_admin_fe.name
  variable_name = "PUBLIC_CLIENT_ID"
  value         = "admin-app"
}
