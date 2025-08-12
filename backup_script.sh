#!/bin/bash
# Database Backup Script (commonly contains hardcoded credentials)

# Database Configuration
DB_HOST="prod-db.company.com"
DB_USER="backup_user"
DB_PASS="backup_script_password_123"
DB_NAME="production_database"

# AWS S3 Configuration for backups
AWS_ACCESS_KEY="AKIAIOSFODNN7EXAMPLE"
AWS_SECRET_KEY="wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
S3_BUCKET="company-database-backups"

# Backup timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="backup_${DB_NAME}_${TIMESTAMP}.sql"

echo "Starting database backup..."
echo "Connecting to: $DB_HOST as $DB_USER"

# Create database dump (credentials exposed in process list)
PGPASSWORD=$DB_PASS pg_dump -h $DB_HOST -U $DB_USER -d $DB_NAME > $BACKUP_FILE

# Upload to S3 (credentials exposed in command)
export AWS_ACCESS_KEY_ID=$AWS_ACCESS_KEY
export AWS_SECRET_ACCESS_KEY=$AWS_SECRET_KEY
aws s3 cp $BACKUP_FILE s3://$S3_BUCKET/

echo "Backup completed: $BACKUP_FILE"
echo "Uploaded to S3: s3://$S3_BUCKET/$BACKUP_FILE"

# Cleanup
rm $BACKUP_FILE