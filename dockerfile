#!/bin/bash

# Build Docker image
docker build -t bhaktisutar2004/ass1seta5:latest .

# Run container (detached)
docker run --name ass1seta5-container-${BUILD_NUMBER} -d -p 8099:8099 bhaktisutar2004/ass1seta5:latest

# Docker login using Jenkins credentials
echo "$DOCKER_PASSWORD" | docker login -u "$DOCKER_USERNAME" --password-stdin

# Push image to Docker Hub
docker push bhaktisutar2004/ass1seta5:latest
