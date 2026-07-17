variable "resource_group_name" {
  type        = string
  description = "Name of the resource group."

  validation {
    condition     = length(var.resource_group_name) >= 1 && length(var.resource_group_name) <= 90
    error_message = "resource_group_name must be 1-90 characters."
  }
}

variable "location" {
  type        = string
  description = "Azure region for resources."
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to all resources."
  default     = {}
}

variable "sql_server_name" {
  type        = string
  description = "Globally-unique Azure SQL Server name."

  validation {
    condition     = can(regex("^[a-z0-9-]{1,63}$", var.sql_server_name))
    error_message = "sql_server_name must be 1-63 chars, lowercase letters/numbers/hyphens only."
  }
}

variable "sql_admin_login" {
  type        = string
  description = "SQL admin login name."
  default     = "sqladmin"

  validation {
    condition     = can(regex("^[A-Za-z][A-Za-z0-9_]{2,127}$", var.sql_admin_login))
    error_message = "sql_admin_login must start with a letter and be 3-128 characters (letters, numbers, underscore)."
  }
}

variable "sql_database_name" {
  type        = string
  description = "Azure SQL Database name."
  default     = "appdb"

  validation {
    condition     = length(var.sql_database_name) >= 1 && length(var.sql_database_name) <= 128
    error_message = "sql_database_name must be 1-128 characters."
  }
}

variable "sql_database_sku_name" {
  type        = string
  description = "Database SKU name (e.g., GP_S_Gen5_2 for serverless, S0, GP_Gen5_2)."
  default     = "S0"
}

variable "sql_database_max_size_gb" {
  type        = number
  description = "Max DB size in GB."
  default     = 5

  validation {
    condition     = var.sql_database_max_size_gb >= 1
    error_message = "sql_database_max_size_gb must be >= 1."
  }
}

variable "sql_allowed_ip_rules" {
  type = map(object({
    start_ip = string
    end_ip   = string
  }))
  description = "Map of firewall rules to allow client public IP ranges to reach Azure SQL over TCP/1433."
  default     = {}
}

variable "sql_allow_azure_services" {
  type        = bool
  description = "If true, enables the special 0.0.0.0 rule to allow Azure services."
  default     = false
}
