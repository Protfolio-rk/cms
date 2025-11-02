resource "aws_docdb_subnet_group" "db" {
  name       = "${var.project_name}-docdb-subnet-group"
  subnet_ids = var.subnet_ids

  tags = {
    Name = "${var.project_name}-docdb-subnet-group"
  }
}

resource "aws_docdb_cluster" "db" {
  cluster_identifier              = "${var.project_name}-docdb"
  engine                          = "docdb"
  engine_version                  = "5.0.0"
  master_username                 = var.master_username
  master_password                 = var.master_password
  db_subnet_group_name            = aws_docdb_subnet_group.db.name
  vpc_security_group_ids          = var.security_group_ids
  backup_retention_period         = 1
  apply_immediately               = true
  deletion_protection             = false
  skip_final_snapshot             = true
  db_cluster_parameter_group_name = aws_docdb_cluster_parameter_group.db.name
  port                            = 27017

  serverless_v2_scaling_configuration {
    min_capacity = 0.5
    max_capacity = 1
  }

  tags = {
    Name = "${var.project_name}-docdb-cluster"
  }
}

resource "aws_docdb_cluster_parameter_group" "db" {
  name        = "${var.project_name}-docdb-parameter-group"
  family      = "docdb5.0"
  description = "DocumentDB parameter group for ${var.project_name}"

  parameter {
    name  = "tls"
    value = "disabled"
  }
  parameter {
    name  = "ttl_monitor"
    value = "disabled"
  }

  tags = {
    Name = "${var.project_name}-docdb-parameter-group"
  }
}

resource "aws_docdb_cluster_instance" "db_instance" {
  instance_class = "db.serverless"
  identifier     = "${var.project_name}-docdb-instance"
  promotion_tier = 0
  cluster_identifier = aws_docdb_cluster.db.id
}