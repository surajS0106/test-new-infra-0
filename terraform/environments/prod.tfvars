resource_group_name = "rg-sql-prod"
location            = "westeurope"

tags = {
  environment = "prod"
  project     = "demo"
  owner       = "platform"
}

sql_server_name   = "sql-demo-prod-0001"
sql_database_name = "appdb"

# Premium-ish choice for production: General Purpose, provisioned, zone redundant
sql_database_sku_name    = "GP_Gen5_2"
sql_database_max_size_gb = 50

# Prefer Private Endpoint for production. If you must use public access, constrain to specific egress IPs.
sql_allowed_ip_rules = {
  office = {
    start_ip = "203.0.113.10"
    end_ip   = "203.0.113.10"
  }
}

sql_allow_azure_services = false
