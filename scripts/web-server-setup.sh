#!/bin/bash

# NEXACLOUD - Web Server Setup
# AWS Three-Tier Architecture
# Run on the public Web EC2 instance

set -e

echo "Starting NEXACLOUD Web Server Setup..."

# Update packages
sudo yum update -y

# Install Apache
sudo yum install -y httpd

# Start and enable Apache
sudo systemctl start httpd
sudo systemctl enable httpd

# Create a basic test page if no index page exists
if [ ! -f /var/www/html/index.html ]; then
    sudo tee /var/www/html/index.html > /dev/null <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>NEXACLOUD</title>
</head>
<body>
    <h1>NEXACLOUD AWS Three-Tier Application</h1>
    <p>Web Server is running successfully.</p>
</body>
</html>
EOF
fi

# Restart Apache
sudo systemctl restart httpd

echo "Web Server setup completed successfully!"
echo "Apache service status:"
sudo systemctl status httpd --no-pager
