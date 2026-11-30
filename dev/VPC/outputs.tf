output "vpc_id" {
    value = module.vpc.vpcid
}

output "publicsubnet_id" {
    value = module.vpc.publicsubnet
}

output "pvtsubnet_id" {
    value = module.vpc.pvtsubnet
}