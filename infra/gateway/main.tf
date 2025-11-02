resource "aws_apigatewayv2_api" "cms_api" {
  name          = "${var.project_name}-cms-api"
  protocol_type = "HTTP"

  disable_execute_api_endpoint = false

  tags = {
    Name = "${var.project_name}-cms-api"
  }
}

resource "aws_apigatewayv2_integration" "cms_integration" {
  api_id             = aws_apigatewayv2_api.cms_api.id
  integration_type   = "HTTP_PROXY"
  integration_method = "ANY"
  integration_uri    = var.apigw_listener_arn
  connection_type    = "VPC_LINK"
  connection_id      = var.apigw_vpc_link_id
}

resource "aws_apigatewayv2_route" "cms_route" {
  api_id    = aws_apigatewayv2_api.cms_api.id
  route_key = "ANY /{proxy+}"
  target    = "integrations/${aws_apigatewayv2_integration.cms_integration.id}"
}

resource "aws_apigatewayv2_stage" "cms_stage" {
  api_id      = aws_apigatewayv2_api.cms_api.id
  name        = "$default"
  auto_deploy = true

  tags = {
    Name = "${var.project_name}-cms-stage"
  }
}