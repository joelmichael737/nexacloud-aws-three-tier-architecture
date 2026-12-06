
#!/bin/bash

# NEXACLOUD - Database Setup
# AWS Three-Tier Architecture
# Run from the Application EC2 instance

set -e

echo "Starting NEXACLOUD Database Setup..."

# Install MySQL-compatible client
sudo yum update -y
sudo yum install -y mariadb

# Check MySQL client installation
mysql --version

# Verify required database configuration
if [ -z "$DB_HOST" ] || [ -z "$DB_USER" ]; then
    echo "Error: Set DB_HOST and DB_USER environment variables."
    echo "Example:"
    echo "export DB_HOST='your-rds-endpoint'"
    echo "export DB_USER='your-database-username'"
    exit 1
fi

echo "Checking Amazon RDS connectivity..."

# Test database connection
mysql -h "$DB_HOST" -u "$DB_USER" -p \
    -e "SELECT VERSION();"

echo "RDS connectivity test completed successfully!"

# Locate SQL file in the project repository
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SQL_FILE="$SCRIPT_DIR/../database/commands.sql"

# Execute SQL script if available
if [ -f "$SQL_FILE" ]; then
    echo "Found SQL file: $SQL_FILE"
    echo "Executing database commands..."

    mysql -h "$DB_HOST" -u "$DB_USER" -p < "$SQL_FILE"

    echo "SQL commands executed successfully!"
else
    echo "SQL file not found: $SQL_FILE"
    echo "Please check the database folder."
fi

echo "NEXACLOUD Database Setup completed!"
