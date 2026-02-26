#!/bin/bash
# Install Apache and create a simple website showing hostname

# Update system
yum update -y

# Install Apache
yum install -y httpd

# Get instance hostname and metadata
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)
HOSTNAME=$(hostname)
AZ=$(curl -s http://169.254.169.254/latest/meta-data/placement/availability-zone)
PRIVATE_IP=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)

# Create a simple HTML page
cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Load Balancer Test - Server Info</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .container {
            text-align: center;
            background: rgba(255, 255, 255, 0.1);
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
            backdrop-filter: blur(4px);
        }
        h1 {
            font-size: 2.5em;
            margin-bottom: 20px;
        }
        .info {
            font-size: 1.2em;
            margin: 10px 0;
            padding: 10px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 5px;
        }
        .server-number {
            font-size: 3em;
            font-weight: bold;
            color: #ffd700;
            margin: 20px 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚀 Load Balancer Test Page</h1>
        <div class="server-number">Server: ${HOSTNAME}</div>
        <div class="info"><strong>Instance ID:</strong> ${INSTANCE_ID}</div>
        <div class="info"><strong>Hostname:</strong> ${HOSTNAME}</div>
        <div class="info"><strong>Availability Zone:</strong> ${AZ}</div>
        <div class="info"><strong>Private IP:</strong> ${PRIVATE_IP}</div>
        <div class="info"><strong>Timestamp:</strong> $(date)</div>
        <p style="margin-top: 30px; font-size: 0.9em; opacity: 0.8;">
            Refresh the page to see different servers if load balancer is working correctly!
        </p>
    </div>
</body>
</html>
EOF

# Set proper permissions
chmod 644 /var/www/html/index.html

# Start and enable Apache
systemctl start httpd
systemctl enable httpd

# Create a simple health check endpoint
echo "OK" > /var/www/html/health.html
