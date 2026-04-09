#!/bin/bash

# Configuration
# Replace 'kaljo14' with your Docker Hub username or registry URL if different
REGISTRY="kaljo14" 
IMAGE_NAME="personal-website"
TAG="latest"

FULL_IMAGE_NAME="$REGISTRY/$IMAGE_NAME:$TAG"

# 1. Build the image
echo "Building $FULL_IMAGE_NAME..."
docker build -t $FULL_IMAGE_NAME . # Assumes Dockerfile is in the current directory

# Check if build succeeded
if [ $? -ne 0 ]; then
    echo "Docker build failed! Exiting."
    exit 1
fi

# 2. Push the image
echo "Pushing $FULL_IMAGE_NAME to registry..."
docker push $FULL_IMAGE_NAME

# Check if push succeeded
if [ $? -ne 0 ]; then
    echo "Docker push failed! Make sure you are logged in (docker login) and have permissions."
    exit 1
fi

echo "Successfully built and pushed $FULL_IMAGE_NAME"
