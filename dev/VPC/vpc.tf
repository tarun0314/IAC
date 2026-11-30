module "vpc" {
  source = "../../modules/vpc"

  vpccidr          = var.vpccidr
  dns_hostnames    = var.dns_hostnames
  dns_support      = var.dns_support
  pubsubnetname    = var.pubsubnetname
  pvtsubnetname    = var.pvtsubnetname
  pub_subnet_range = var.pub_subnet_range
  pvt_subnet_range = var.pvt_subnet_range

}