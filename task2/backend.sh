#!/bin/bash
set -e

apt-get update -y


apt-get install -y git python3 python3-pip python3-venv


git clone https://github.com/tyagioo7/aws-docker-thor-ap.git /app


cd /app/backend



python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt



nohup python app.py > /var/log/backend.log 2>&1 < /dev/null &

echo "Backend setup completed"
