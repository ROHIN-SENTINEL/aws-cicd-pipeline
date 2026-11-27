
#!/bin/bash
set -e

echo "Checking Nginx configuration..."
nginx -t

echo "Restarting Nginx..."
systemctl restart nginx

echo "Nginx restarted successfully"
