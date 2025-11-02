output "apigateway_domain_name" {
  description = "API Gateway default domain name (without protocol) exposed at root"
  value       = module.apigateway.apigateway_domain_name
}

output "cdn_domain_name" {
  description = "CloudFront CDN domain name"
  value       = module.s3.cdn_domain_name
}
