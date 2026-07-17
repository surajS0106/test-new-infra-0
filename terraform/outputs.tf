output "sql_server_id" {
  value       = azurerm_mssql_server.this.id
  description = "Resource ID of the Azure SQL Server."
}

output "sql_server_fqdn" {
  value       = azurerm_mssql_server.this.fully_qualified_domain_name
  description = "FQDN of the Azure SQL Server."
}

output "sql_database_id" {
  value       = azurerm_mssql_database.this.id
  description = "Resource ID of the Azure SQL Database."
}

output "sql_admin_login" {
  value       = var.sql_admin_login
  description = "SQL admin login name (password is generated)."
}

output "sql_admin_password" {
  value       = random_password.sql_admin.result
  description = "Generated SQL admin password."
  sensitive   = true
}
