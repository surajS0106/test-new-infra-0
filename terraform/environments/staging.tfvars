resource_group_name = "rg-sql-staging"
location            = "westeurope"

tags = {
  environment = "staging"
  project     = "demo"
  owner       = "platform"
}

sql_server_name   = "sql-demo-staging-0001"
sql_database_name = "appdb"

sql_database_sku_name     = "S1"
sql_database_max_size_gb  = 10

sql_allowed_ip_rules = {
  office = {
    start_ip = "203.0.113.10"
    end_ip   = "203.0.113.10"
  }
}

sql_allow_azure_services = false
