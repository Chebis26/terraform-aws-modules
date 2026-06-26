variable "bucket_name" { type = string }
variable "force_destroy" { type = bool; default = false }
variable "versioning_enabled" { type = bool; default = true }
variable "mfa_delete" { type = bool; default = false }
variable "kms_key_arn" { type = string; default = null }
variable "access_log_bucket" { type = string; default = null }
variable "bucket_policy" { type = string; default = null }

variable "lifecycle_rules" {
  type = list(object({
    id                                  = string
    transitions                         = list(object({ days = number; storage_class = string }))
    expiration_days                     = optional(number)
    noncurrent_version_expiration_days  = optional(number)
  }))
  default = []
}

variable "event_notifications" {
  type = list(object({
    type            = string
    destination_arn = string
    events          = list(string)
    filter_prefix   = optional(string, "")
  }))
  default = []
}

variable "tags" { type = map(string); default = {} }
