#!/bin/bash
set -euo pipefail
nginx -t
systemctl restart nginx
