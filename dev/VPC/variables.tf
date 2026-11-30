variable "vpccidr" {
  description = "This Variable is for VPC CIDR"
  type        = string
}

variable "dns_hostnames" {
  description = "This is for the hostnames"
  type        = bool
}

variable "dns_support" {
  description = "This is for the Support"
  type        = bool
}

variable "pubsubnetname" {
  type        = string
  description = "name of public subnet"
}

variable "pvtsubnetname" {
  description = "name of the subnet"
  type        = string
}

variable "pub_subnet_range" {
  description = "This is for the number of subnets"
  type        = list(string)
}

variable "pvt_subnet_range" {
  description = "This is for the number of subnets"
  type        = list(string)
}