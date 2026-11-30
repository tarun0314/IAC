terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}

resource "aws_instance" "example" {
  ami                                  = "ami-09f6e62a9fe578f92"
  associate_public_ip_address          = false
  availability_zone                    = "us-west-2a"
  disable_api_stop                     = false
  disable_api_termination              = false
  ebs_optimized                        = true
  get_password_data                    = false
  hibernation                          = false
  iam_instance_profile                 = "OC-SSM-AutomationRole"
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.micro"
  monitoring                           = false
  placement_partition_number           = 0
  private_ip                           = "10.10.4.38"
  source_dest_check                    = true
  subnet_id                            = "subnet-0d46532eb34625c3b"
  
  tags = {
    APPENV                        = "development"
    APPID                         = "NaN"
    BILLINGCODE                   = "LPE43423-01-04-01-1000"
    BILLINGCONTACT                = "pdeepikaravali@deloitte.com"
    BUSINESSAREA                  = ""
    CMS                           = "us-deloitteplatformspilot"
    COUNTRY                       = "US"
    CSCLASS                       = "Confidential"
    CSQUAL                        = "Intellectual Property"
    CSTYPE                        = "Internal"
    ENVIRONMENT                   = "NPD"
    FUNCTION                      = "CON"
    GROUPCONTACT                  = "pdeepikaravali@deloitte.com"
    MEMBERFIRM                    = "US"
    NETWORK                       = "NODATA"
    Name                          = "my-instance"
    OC_EC2_SSM_IAM_ROLE_VALIDATOR = "27-11-2026T08:00:44"
    PRIMARYCONTACT                = "pdeepikaravali@deloitte.com"
    SECONDARYCONTACT              = "gbehara@deloitte.com"
  }
  
  vpc_security_group_ids = ["sg-025ce3f04b4cb04ee"]
  
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }
  
  cpu_options {
    core_count       = 1
    threads_per_core = 2
  }
  
  credit_specification {
    cpu_credits = "unlimited"
  }
  
  enclave_options {
    enabled = false
  }
  
  maintenance_options {
    auto_recovery = "default"
  }
  
  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = "disabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }
  
  private_dns_name_options {
    enable_resource_name_dns_a_record    = false
    enable_resource_name_dns_aaaa_record = false
    hostname_type                        = "ip-name"
  }
  
  root_block_device {
    delete_on_termination = true
    encrypted             = true
    iops                  = 3000
    kms_key_id            = "arn:aws:kms:us-west-2:038462758335:key/5fa8f681-e063-4c97-b819-584a6169b83d"
    throughput            = 125
    volume_size           = 8
    volume_type           = "gp3"
  }
}
