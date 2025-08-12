# Demo Application

This is a demo application for testing HoneyHub security monitoring.

## Setup

1. Copy environment variables:
   \\\ash
   cp .env.example .env
   \\\

2. Update configuration in \config/production.json\

3. Run with Docker:
   \\\ash
   docker-compose up
   \\\

## Security Note

⚠️ **WARNING**: This repository contains honeypot credentials for security testing.
Do not use these credentials in production!

## Credentials (FOR TESTING ONLY)

- AWS Access Key: AKIAIOSFODNN7EXAMPLE
- Database Password: super_secret_db_password
- API Key: honeypot_api_key_12345

These are monitored by HoneyHub security platform.
