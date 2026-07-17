resource_group_name = "rg-sql-dev"
location            = "westeurope"

tags = {
  environment = "dev"
  project     = "demo"
  owner       = "platform"
}

# Must be globally unique
sql_server_name = "sql-demo-dev-0001"
sql_database_name = "appdb"

# Allow your public IP(s) here (examples)
sql_allowed_ip_rules = {
  office = {
    start_ip = "203.0.113.10"
    end_ip   = "203.0.113.10"
  }
}

# Set true only if you explicitly want the Allow Azure Services (0.0.0.0) rule
sql_allow_azure_services = false
