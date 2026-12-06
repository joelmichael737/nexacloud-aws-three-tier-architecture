
#!/bin/bash

# NEXACLOUD - Application Server Setup
# AWS Three-Tier Architecture
# Run on the private Application EC2 instance

set -e

echo "Starting NEXACLOUD Application Server Setup..."

# Update packages
sudo yum update -y

# Install Python and required tools
sudo yum install -y python3 python3-pip

# Create application directory
sudo mkdir -p /opt/nexacloud

# Set ownership
sudo chown -R ec2-user:ec2-user /opt/nexacloud

# Create Python virtual environment
python3 -m venv /opt/nexacloud/venv

# Activate virtual environment
source /opt/nexacloud/venv/bin/activate

# Upgrade pip
python -m pip install --upgrade pip

# Install backend dependencies
if [ -f /opt/nexacloud/requirements.txt ]; then
    pip install -r /opt/nexacloud/requirements.txt
else
    pip install Flask flask-cors mysql-connector-python
fi

echo "Python environment setup completed!"

# Verify installed packages
pip list

echo "NEXACLOUD Application Server setup completed successfully!"
echo "Application directory: /opt/nexacloud"
echo "Virtual environment: /opt/nexacloud/venv"
echo "Backend application should be deployed separately."
