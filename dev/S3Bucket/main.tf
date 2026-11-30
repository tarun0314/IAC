module "s3" {
    source = "../../modules/s3"

    bucket = var.bucket
    region = var.region
}