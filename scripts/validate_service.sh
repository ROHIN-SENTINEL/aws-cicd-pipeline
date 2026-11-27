
#!/bin/bash
set -e

echo "Checking Nginx status..."
systemctl is-active --quiet nginx

echo "Testing web application..."
curl -fsS http://localhost/ | grep -q "AWS CI/CD Pipeline Project"

echo "Application validation successful"
