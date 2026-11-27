#!/bin/bash
set -euo pipefail
systemctl is-active --quiet nginx
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
curl -fsS http://localhost/ -o "$tmp"
grep -q "AWS CI/CD Pipeline Project" "$tmp"
for path in academy/ games/packet-rush/ labs/ projects/; do curl -fsS -o /dev/null "http://localhost/$path"; done
