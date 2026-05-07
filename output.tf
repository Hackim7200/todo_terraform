
output "cloudfront_diestribution_url" {
    value = module.s3.cloudfront_domain_name
}
output "hosted_ui_login_url" {
    value = "https://${module.cognito.domain}.auth.${var.aws_region}.amazoncognito.com/login?response_type=code&client_id=${module.cognito.client_id}&redirect_uri=https://${module.cognito.app_host}/"
}

