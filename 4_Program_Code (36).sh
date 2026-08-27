#!/bin/bash
# ==============================================================================
# Experiment 9: Docker Hub Container Management Workflow Automation
# Course: CS4V51 Cloud Computing Laboratory
# ==============================================================================

set -e

echo "=== 1. Checking Docker Engine Status ==="
docker version

echo -e "\n=== 2. Pulling and Running Nginx Web Server (Port 8080:80) ==="
docker container run --detach --publish 8080:80 --name nginx-web-server nginx
sleep 2

echo -e "\n=== 3. Verifying Nginx HTTP Response ==="
curl -I http://localhost:8080

echo -e "\n=== 4. Pulling and Running MongoDB Server (Port 8081:27017) ==="
docker container run --detach --publish 8081:27017 --name mongo-db-server mongo:4.4
sleep 3

echo -e "\n=== 5. Listing All Active Containers ==="
docker container ls

echo -e "\n=== 6. Stopping and Cleaning Container Resources ==="
docker container stop nginx-web-server mongo-db-server
docker system prune -f

echo -e "\n=== Workflow Completed Successfully ==="
