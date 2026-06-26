variable "name" { type = string }
variable "description" { type = string }
variable "deletion_window_in_days" { type = number; default = 30 }
variable "multi_region" { type = bool; default = false }
variable "replica_region" { type = string; default = null }
variable "key_policy" { type = string; default = null }
variable "tags" { type = map(string); default = {} }
