data "ovh_me" "account" {}

resource "ovh_vps" "k3s" {
  display_name   = var.vps_name
  ovh_subsidiary = data.ovh_me.account.ovh_subsidiary

  plan = [
    {
      duration     = "P1M"
      plan_code    = var.plan_code
      pricing_mode = "default"

      configuration = [
        {
          label = "vps_datacenter"
          value = "WAW"
        },
        {
          label = "vps_os"
          value = "Ubuntu 25.04"
        }
      ]
    }
  ]

  do_not_send_password = true
}
