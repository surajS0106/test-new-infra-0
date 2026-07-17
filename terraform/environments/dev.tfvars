resource_group_name = "rg-sql-dev"
location            = "westeurope"

tags = {
  environment = "dev"
  project     = "demo"
  owner       = "platform"
  suraj       = "suraj"
}

sql_server_name   = "sql-demo-dev-0001"
sql_database_name = "appdb"

sql_database_sku_name     = "S0"
sql_database_max_size_gb  = 5

sql_allowed_ip_rules = {
  office = {
    start_ip = "203.0.113.10"
    end_ip   = "203.0.113.10"
  }
}

sql_allow_azure_services = false
