module "tictactoe_bogolyandras_com" {
  source = "../modules/bunny_static_website"

  name     = "tictactoe-bogolyandras-com"
  hostname = "tictactoe.bogolyandras.com"

  # Web app with client-side routing
  single_page_app = true

  # Attach the hostname only after the DNS record and a short wait for it to propagate
  dns_ready = time_sleep.tictactoe_dns.id
}
