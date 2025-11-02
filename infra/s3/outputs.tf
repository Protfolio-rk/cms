output "iam_user_access_key_id" {
	description = "IAM user access key ID for S3 bucket management"
	value       = aws_iam_access_key.images_manager.id
	sensitive 	= true
}

output "iam_secret_access_key" {
	description = "IAM user secret access key for S3 bucket management"
	value = aws_iam_access_key.images_manager.secret
	sensitive 	= true
}

output "cdn_domain_name" {
	value = aws_cloudfront_distribution.images_cdn.domain_name
}