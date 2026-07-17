# Azure SQL Database (OpenTofu)

This OpenTofu configuration deploys:
- Resource Group
- Azure SQL Server
- Azure SQL Database
- SQL Server firewall rules (source IP ranges)

## Important note about ports 80/443
Azure SQL Database is not exposed on ports 80/443.
- Azure SQL listens on **TCP/1433** (and sometimes redirect behavior uses additional ports, but firewall rules are still *IP-based*, not port-based).
- `azurerm_mssql_firewall_rule` **cannot** open ports; it only allows **client source IP ranges**.

If you need private-only access, consider using **Private Endpoint** instead of public firewall rules.

## Usage
1. Fill in `terraform/terraform.tfvars` (or use `terraform/environments/*.tfvars`).
2. Run OpenTofu:
   - `tofu init`
   - `tofu plan -var-file=terraform/terraform.tfvars`
   - `tofu apply -var-file=terraform/terraform.tfvars`

## Security
- The SQL admin password is generated via the `random` provider and marked sensitive in outputs.
- For production, store the generated password in **Azure Key Vault** (recommended).
