resource "aws_lb_target_group" "cms" {
  name        = "${var.project_name}-cms-tg"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.vpc_id
  target_type = "ip"

  deregistration_delay = 30

  health_check {
    protocol = "HTTP"
    path     = "/api/ping"
    port     = "traffic-port"
    matcher  = "200-399"
    interval = 30
    timeout  = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name = "${var.project_name}-cms-tg"
  }
}

resource "aws_lb_listener" "cms" {
  load_balancer_arn = var.alb_arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.cms.arn
  }

  tags = {
    Name = "${var.project_name}-cms-listener"
  }
}
