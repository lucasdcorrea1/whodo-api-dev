#!/bin/bash

# Verifica se foi fornecido o nome do serviço
if [ -z "$1" ]; then
    echo "Usage: $0 <service-name>"
    exit 1
fi

SERVICE=$1

# Verifica se o serviço existe
if [ ! -d "/workspace/$SERVICE" ]; then
    echo "Service $SERVICE not found!"
    exit 1
fi

echo "Building $SERVICE..."

# Build da imagem
docker build -t $REGISTRY_URL/$SERVICE:latest -f /workspace/$SERVICE/Dockerfile /workspace/$SERVICE

# Push da imagem para o registry
docker push $REGISTRY_URL/$SERVICE:latest

echo "Build and push completed for $SERVICE" 