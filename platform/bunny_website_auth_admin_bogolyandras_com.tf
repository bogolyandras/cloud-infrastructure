module "auth_admin_bogolyandras_com" {
  source = "../modules/bunny_static_website"

  name     = "auth-admin-bogolyandras-com"
  hostname = "auth-admin.bogolyandras.com"

  # React app with client-side routing
  single_page_app = true
}
