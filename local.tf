locals {
  resource_name_prefix = "${var.bussiness_unit}-${var.env}"
  project_tags = {          #project tag is name
    environment   = var.env #expression but expression should be in key value format
    business_unit = var.bussiness_unit
    Owner         = "platform-team"
    MangedBy      = "Terraform Team"
    Finance       = "Platform Team"
  }
}