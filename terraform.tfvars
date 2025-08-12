# Terraform Variables (Infrastructure as Code secrets)
# These are commonly targeted by scanners

# AWS Configuration
aws_access_key = "AKIAIOSFODNN7EXAMPLE"
aws_secret_key = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
aws_region     = "us-east-1"

# Database Configuration
db_username = "prod_admin"
db_password = "terraform_db_password_123"
db_host     = "prod-rds.us-east-1.rds.amazonaws.com"

# Application Secrets
app_secret_key = "terraform_app_secret_key_12345"
jwt_secret     = "terraform_jwt_secret_extremely_long_123456789"

# Third-party API Keys
stripe_secret_key = "sk_live_terraform_stripe_key_123456789"
sendgrid_api_key  = "SG.terraform_sendgrid.abcdef123456789"

# SSH Keys
ssh_private_key_path = "~/.ssh/prod_terraform_key"
ssh_public_key       = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC7... terraform@company.com"