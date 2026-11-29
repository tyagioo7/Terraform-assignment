#!/bin/bash
set -e


apt-get update -y


apt-get install -y git python3 python3-venv python3-pip nodejs npm


git clone https://github.com/tyagioo7/aws-docker-thor-ap.git /myapp


cd /myapp/backend
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt


cd /myapp/frontend
npm ci


cd /myapp/backend
nohup python3 app.py &


cd /myapp/frontend
nohup node server.js &
