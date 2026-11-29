#!/bin/bash
set -e

apt-get update -y

apt-get install -y git nodejs npm

git clone https://github.com/tyagioo7/aws-docker-thor-ap.git /app

cd /app/frontend

npm ci

export BACKEND_URL="http://${backend_private_ip}:5000"

nohup node server.js > /var/log/frontend.log 2>&1 < /dev/null &

echo "Frontend setup completed"