module "tictactoe_bogolyandras_com_deploy" {
  source = "../modules/bunny_static_website_deploy"

  repository = github_repository.tictactoe_web.name
  website    = module.tictactoe_bogolyandras_com
  api_key    = var.bunnynet_api_key
}
