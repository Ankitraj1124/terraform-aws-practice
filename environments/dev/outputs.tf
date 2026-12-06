#vpc outputs
output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}


#s3 outputs 
output "s3_bucket_name" {
  description = "Name of the DEV S3 bucket"
  value       = module.s3.bucket_id
}

output "s3_bucket_arn" {
  description = "ARN of the DEV S3 bucket"
  value       = module.s3.bucket_arn
}

output "s3_bucket_domain_name" {
  description = "Regional domain name of the DEV S3 bucket"
  value       = module.s3.bucket_domain_name
}


#Lamda outputs 
output "lambda_function_name" {
  description = "Name of the DEV Lambda function"
  value       = module.lambda.lambda_function_name
}

output "lambda_function_arn" {
  description = "ARN of the DEV Lambda function"
  value       = module.lambda.lambda_function_arn
}

output "lambda_invoke_arn" {
  description = "Invocation ARN of the DEV Lambda function"
  value       = module.lambda.lambda_invoke_arn
}

output "lambda_execution_role_arn" {
  description = "Execution role ARN of the DEV Lambda function"
  value       = module.lambda.lambda_execution_role_arn
}



#Alb outputs 
output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "alb_arn" {
  value = module.alb.alb_arn
}

output "target_group_arn" {
  value = module.alb.target_group_arn
}


