resource "citrixadc_sslprofile" "SSL_Labs_Profile_Q1_2025" {
  name = "SSL_Labs_Profile_Q1_2025"
  sessreuse = "ENABLED"
  sesstimeout = "120"
  tls1 = "DISABLED"
  tls11 = "DISABLED"
  tls13 = "ENABLED"
  ocspstapling = "ENABLED"
  denysslreneg = "NONSECURE"
  hsts = "ENABLED"
  maxage = "157680000"
}
