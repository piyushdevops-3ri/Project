#!/bin/bash
# Log everything to a file for debugging
exec > /var/log/userdata.log 2>&1

echo "===== Starting Zomato Clone Setup ====="

# Update system
apt update -y
apt install -y curl unzip git

# Install Node.js 18
curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt install -y nodejs

echo "Node version: $(node -v)"
echo "NPM version: $(npm -v)"

# Clone the project from GitHub
cd /home/ubuntu
git clone https://github.com/YOUR_GITHUB_USERNAME/Zomato-Clone.git

cd Zomato-Clone

# Install dependencies
npm install --legacy-peer-deps

# Install PM2 to keep app running in background
npm install -g pm2

# Start the app using PM2
pm2 start npm --name "zomato-clone" -- start
pm2 startup
pm2 save

echo "===== Zomato Clone Setup Complete ====="
echo "App running at http://$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4):3000"
