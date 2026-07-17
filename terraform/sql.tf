resource "random_password" "sql_admin" {
  length           = 24
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "azurerm_mssql_server" "this" {
  name                         = var.sql_server_name
  resource_group_name          = azurerm_resource_group.main.name
  location                     = azurerm_resource_group.main.location
  version                      = "12.0"
  administrator_login          = var.sql_admin_login
  administrator_login_password = random_password.sql_admin.result
  minimum_tls_version          = "1.2"

  public_network_access_enabled = true

  tags = var.tags
}

resource "azurerm_mssql_database" "this" {
  name      = var.sql_database_name
  server_id = azurerm_mssql_server.this.id

  sku_name    = var.sql_database_sku_name
  max_size_gb = var.sql_database_max_size_gb

  collation    = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"

  tags = var.tags

  lifecycle {
    prevent_destroy = true
  }
}

# NOTE:
# Azure SQL Database does not support opening ports (80/443) via firewall rules.
# SQL firewall rules only allow/deny traffic by SOURCE IP range, and SQL listens on TCP/1433.
# Use these rules to allow specific client public IP(s).
resource "azurerm_mssql_firewall_rule" "allowed_ips" {
  for_each = var.sql_allowed_ip_rules

  name             = each.key
  server_id        = azurerm_mssql_server.this.id
  start_ip_address = each.value.start_ip
  end_ip_address   = each.value.end_ip
}

# Optional: allow Azure services to access this server (0.0.0.0)
resource "azurerm_mssql_firewall_rule" "allow_azure_services" {
  count = var.sql_allow_azure_services ? 1 : 0

  name             = "AllowAzureServices"
  server_id        = azurerm_mssql_server.this.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}
