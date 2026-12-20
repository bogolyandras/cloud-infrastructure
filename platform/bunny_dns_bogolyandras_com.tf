resource "bunnynet_dns_zone" "bogolyandras_com" {
  domain         = "bogolyandras.com"
  dnssec_enabled = true
  log_enabled    = true
  log_anonymized = false
}

resource "bunnynet_dns_record" "bogolyandras_com_caa" {
  zone = bunnynet_dns_zone.bogolyandras_com.id

  name  = ""
  type  = "CAA"
  value = "letsencrypt.org"
  tag   = "issue"
}

resource "bunnynet_dns_record" "bogolyandras_com_root" {
  zone = bunnynet_dns_zone.bogolyandras_com.id

  name  = ""
  type  = "CNAME"
  value = module.bogolyandras_com.cdn_hostname
}

resource "bunnynet_dns_record" "bogolyandras_com_www" {
  zone = bunnynet_dns_zone.bogolyandras_com.id

  name  = "www"
  type  = "CNAME"
  value = module.bogolyandras_com.cdn_hostname
}

resource "bunnynet_dns_record" "bogolyandras_com_mx_1" {
  zone = bunnynet_dns_zone.bogolyandras_com.id

  name     = ""
  type     = "MX"
  value    = "eu1-smtp.messagingengine.com"
  priority = 10
}

resource "bunnynet_dns_record" "bogolyandras_com_mx_2" {
  zone = bunnynet_dns_zone.bogolyandras_com.id

  name     = ""
  type     = "MX"
  value    = "eu2-smtp.messagingengine.com"
  priority = 20
}

resource "bunnynet_dns_record" "bogolyandras_com_dkim" {
  for_each = toset(["fm1", "fm2", "fm3"])

  zone = bunnynet_dns_zone.bogolyandras_com.id

  name  = "${each.key}._domainkey"
  type  = "CNAME"
  value = "${each.key}.bogolyandras.com.dkim.fmhosted.com"
}

resource "bunnynet_dns_record" "bogolyandras_com_spf" {
  zone = bunnynet_dns_zone.bogolyandras_com.id

  name  = ""
  type  = "TXT"
  value = "v=spf1 include:spf.messagingengine.com ?all"
}

resource "bunnynet_dns_record" "bogolyandras_com_auth_admin" {
  zone = bunnynet_dns_zone.bogolyandras_com.id

  name  = "auth-admin"
  type  = "CNAME"
  value = module.auth_admin_bogolyandras_com.cdn_hostname
}

resource "bunnynet_dns_record" "bogolyandras_com_tictactoe" {
  zone = bunnynet_dns_zone.bogolyandras_com.id

  name  = "tictactoe"
  type  = "CNAME"
  value = module.tictactoe_bogolyandras_com.cdn_hostname
}

# bunny.net checks the DNS when it issues the hostname's certificate, so give the record a moment
resource "time_sleep" "tictactoe_dns" {
  create_duration = "5s"

  depends_on = [bunnynet_dns_record.bogolyandras_com_tictactoe]
}
