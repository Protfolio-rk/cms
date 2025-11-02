resource "aws_ecs_service" "cms" {
  name            = "${var.project_name}-cms-service"
  cluster         = var.ecs_cluster_id
  task_definition = aws_ecs_task_definition.cms.arn
  desired_count   = var.desired_count
  launch_type     = "FARGATE"

  network_configuration {
    subnets          = var.subnet_ids
    assign_public_ip = false
    security_groups  = concat(var.security_group_ids, [aws_security_group.cms_sg.id])
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.cms.arn
    container_name   = "cms"
    container_port   = var.container_port
  }

  deployment_controller {
    type = "ECS"
  }

  tags = {
    Name = "${var.project_name}-cms-service"
  }
}

resource "aws_ecs_task_definition" "cms" {
  family                   = "${var.project_name}-cms"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = var.cms_cpu
  memory                   = var.cms_memory
  execution_role_arn       = var.ecs_role_arn
  task_role_arn            = var.ecs_role_arn

  container_definitions = jsonencode([
    {
      name  = "cms"
      image = "${var.container_image_url}:latest"

      portMappings = [
        {
          containerPort = var.container_port
          protocol      = "tcp"
        }
      ]

      environment = [
        {
          name  = "NODE_ENV"
          value = "production"
        },
        {
          name  = "PORT"
          value = tostring(var.container_port)
        },
        {
          name  = "S3_BUCKET"
          value = var.s3_bucket_name
        },
        {
          name  = "S3_REGION"
          value = var.region
        },
        {
          name  = "DB_CONNECTION_STRING"
          value = var.db_connection_string
        },
        {
          name  = "PAYLOAD_SECRET"
          value = var.payload_secret
        },
        {
          name  = "AWS_ACCESS_KEY_ID"
          value = var.s3_user_access_key
        },
        {
          name  = "AWS_SECRET_ACCESS_KEY"
          value = var.s3_user_secret_key
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.cms_logs.name
          "awslogs-region"        = var.region
          "awslogs-stream-prefix" = "ECS[cms]"
        }
      }

      healthCheck = {
        command     = ["node", "/app/healthcheck.js"]
        interval    = 30
        timeout     = 5
        retries     = 3
        startPeriod = 60
      }
    }
  ])

  tags = {
    Name = "${var.project_name}-cms-task"
  }
}

resource "aws_security_group" "cms_sg" {
  name        = "${var.project_name}-cms-sg"
  description = "Security group for CMS"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = var.container_port
    to_port     = var.container_port
    protocol    = "tcp"
    cidr_blocks = var.vpc_cidr_block
  }

  tags = {
    Name = "${var.project_name}-cms-sg"
  }
}