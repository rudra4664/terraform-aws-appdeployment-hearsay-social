module "cloud_migration_green_instance_profile" {
  source  = "app.terraform.io/NYL-Prod/apps-resources/aws//modules/terraform-aws-instance-profile-windows"
  version = "1.2.8"
  tf_org  = var.tf_org
  lob     = var.lob
  env     = var.env
  name    = "cloud-migration-green"
}

module "cloud_migration_green_instance_profile_camelcase" {
  source  = "app.terraform.io/NYL-Prod/apps-resources/aws//modules/terraform-aws-instance-profile-windows"
  version = "1.2.8"
  tf_org  = var.tf_org
  lob     = var.lob
  env     = var.env
  name    = "CloudMigrationGreen"
}
