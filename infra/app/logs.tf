resource "aws_cloudwatch_log_group" "cms_logs" {
  name              = "/ecs/${var.project_name}-cms"
  retention_in_days = 7

  tags = {
    Name = "${var.project_name}-cms-logs"
  }
}