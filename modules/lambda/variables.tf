
variable "function_name" {
  description = "Name of the Lambda function"
  type        = string
}

variable "environment" {
  description = "Environment in which Lambda is deployed"
  type        = string
}

variable "runtime" {
  description = "Lambda runtime"
  type        = string
  default     = "python3.12"
}

variable "handler" {
  description = "Lambda function handler"
  type        = string
  default     = "lambda_function.lambda_handler"
}

variable "timeout" {
  description = "Maximum execution time in seconds"
  type        = number
  default     = 10
}

variable "memory_size" {
  description = "Lambda memory allocation in MB"
  type        = number
  default     = 128
}
