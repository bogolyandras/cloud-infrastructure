resource "bunnynet_dns_zone" "cestlavie_ovh" {
  domain         = "cestlavie.ovh"
  dnssec_enabled = true
  log_enabled    = true
  log_anonymized = false
}

resource "bunnynet_dns_record" "cestlavie_ovh_caa" {
  zone = bunnynet_dns_zone.cestlavie_ovh.id

  name  = ""
  type  = "CAA"
  value = "letsencrypt.org"
  tag   = "issue"
}

resource "bunnynet_dns_record" "cestlavie_ovh_int_wildcard" {
  zone = bunnynet_dns_zone.cestlavie_ovh.id

  name  = "*.int"
  type  = "A"
  value = "192.168.5.3"
}

resource "bunnynet_dns_record" "cestlavie_ovh_apex" {
  zone = bunnynet_dns_zone.cestlavie_ovh.id

  name  = ""
  type  = "A"
  value = "152.53.32.37"
}

resource "bunnynet_dns_record" "cestlavie_ovh_wildcard" {
  zone = bunnynet_dns_zone.cestlavie_ovh.id

  name  = "*"
  type  = "A"
  value = "152.53.32.37"
}
