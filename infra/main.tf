module "database" {
  source = "./database"

  project_name       = var.project_name
  subnet_ids         = var.subnet_ids
  security_group_ids = [var.database_cluster_sg]
  master_username    = var.db_master_username
  master_password    = var.db_master_password
}

module "s3" {
  source = "./s3"

  project_name = var.project_name
  bucket_name  = var.bucket_name
  region       = var.aws_region
}

module "cms" {
  source = "./app"

  project_name        = var.project_name
  container_image_url = var.cms_repository_url
  region              = var.aws_region

  payload_secret = var.payload_secret

  db_connection_string = module.database.docdb_connection_string

  ecs_cluster_id = var.ecs_cluster_id
  ecs_role_arn   = var.ecs_role_arn
  alb_arn        = var.ecs_lb_arn

  s3_bucket_name     = var.bucket_name
  s3_user_access_key = module.s3.iam_user_access_key_id
  s3_user_secret_key = module.s3.iam_secret_access_key

  vpc_id             = var.vpc_id
  vpc_cidr_block     = [var.vpc_cidr_block]
  subnet_ids         = var.subnet_ids
  security_group_ids = [var.database_client_sg, var.aws_services_gateway_sg_id]
}

module "apigateway" {
  source = "./gateway"

  project_name       = var.project_name
  apigw_listener_arn = module.cms.cms_lb_listener_arn
  apigw_vpc_link_id  = var.api_gateway_vpclink_id
}