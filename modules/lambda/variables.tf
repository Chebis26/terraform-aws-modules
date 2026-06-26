variable "function_name" { type = string }
variable "filename" { type = string }
variable "handler" { type = string }
variable "runtime" { type = string; default = "python3.12" }
variable "timeout" { type = number; default = 30 }
variable "memory_size" { type = number; default = 256 }
variable "source_code_hash" { type = string; default = null }
variable "reserved_concurrent_executions" { type = number; default = -1 }
variable "environment_variables" { type = map(string); default = {} }
variable "layer_arns" { type = list(string); default = [] }
variable "dlq_arn" { type = string; default = null }
variable "log_retention_days" { type = number; default = 30 }
variable "kms_key_arn" { type = string; default = null }
variable "permissions_boundary_arn" { type = string; default = null }
variable "additional_policy_json" { type = string; default = null }
variable "vpc_subnet_ids" { type = list(string); default = null }
variable "vpc_id" { type = string; default = null }
variable "create_function_url" { type = bool; default = false }
variable "function_url_auth_type" { type = string; default = "AWS_IAM" }
variable "function_url_cors_origins" { type = list(string); default = ["*"] }
variable "tags" { type = map(string); default = {} }
