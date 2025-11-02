output "apigateway_domain_name" {
	description = "API Gateway default domain name (without protocol)"
	value       = replace(aws_apigatewayv2_api.cms_api.api_endpoint, "https://", "")
}